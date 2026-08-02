#!/usr/bin/env ruby
# frozen_string_literal: true

# Regenerates every formula in Formula/ and the README table from formulae.json,
# pulling each tool's latest release version and the sha256 GitHub reports for
# each asset. Run by the "Update formulae" workflow, but also runnable locally.

require "json"

ROOT = File.expand_path("..", __dir__)

# Rust target triple -> (Homebrew os block, Homebrew cpu block).
def os_of(target)
  return "macos" if target.include?("apple-darwin")
  return "linux" if target.include?("linux")

  abort "unknown OS for target #{target}"
end

def cpu_of(target)
  return "arm" if target.start_with?("aarch64")
  return "intel" if target.start_with?("x86_64")

  abort "unknown CPU for target #{target}"
end

def api_get(url)
  command = ["curl", "-sSL", "--fail"]
  token = ENV["GITHUB_TOKEN"]
  command += ["-H", "Authorization: Bearer #{token}"] if token && !token.empty?
  command << url
  JSON.parse(IO.popen(command, &:read))
end

def sha256(release, asset_name)
  asset = release.fetch("assets").find { |a| a["name"] == asset_name }
  abort "release has no asset named #{asset_name}" unless asset

  digest = asset["digest"]
  abort "asset #{asset_name} has no sha256 digest" unless digest&.start_with?("sha256:")

  digest.delete_prefix("sha256:")
end

def class_name(name)
  name.split(/[-_]/).map(&:capitalize).join
end

def render_formula(formula, version, assets)
  homepage = "https://github.com/#{formula['repo']}"
  lines = []
  lines << "class #{class_name(formula['name'])} < Formula"
  lines << "  desc #{formula['desc'].dump}"
  lines << "  homepage #{homepage.dump}"
  lines << "  version #{version.dump}"
  lines << "  license #{formula['license'].dump}"

  assets.group_by { |asset| os_of(asset[:target]) }.each do |os, group|
    lines << ""
    lines << "  on_#{os} do"
    group.each do |asset|
      lines << "    on_#{cpu_of(asset[:target])} do"
      lines << "      url #{asset[:url].dump}"
      lines << "      sha256 #{asset[:sha256].dump}"
      lines << "    end"
    end
    lines << "  end"
  end

  lines << ""
  lines << "  def install"
  lines << "    bin.install #{formula['name'].dump}"
  lines << "  end"
  lines << ""
  lines << "  test do"
  lines << "    assert_match version.to_s, shell_output(\"\#{bin}/#{formula['name']} --version\")"
  lines << "  end"
  lines << "end"
  "#{lines.join("\n")}\n"
end

def update_readme(rows)
  path = File.join(ROOT, "README.md")
  readme = File.read(path)
  markers = /<!-- formulae:start -->.*<!-- formulae:end -->/m
  abort "README.md is missing the formulae markers" unless readme.match?(markers)

  table = ["| Formula | Version | Description |", "| --- | --- | --- |"]
  rows.each do |row|
    table << "| [#{row[:name]}](https://github.com/#{row[:repo]}) | #{row[:version]} | #{row[:desc]} |"
  end

  block = "<!-- formulae:start -->\n#{table.join("\n")}\n<!-- formulae:end -->"
  File.write(path, readme.sub(markers, block))
end

formulae = JSON.parse(File.read(File.join(ROOT, "formulae.json")))
rows = []

formulae.each do |formula|
  release = api_get("https://api.github.com/repos/#{formula['repo']}/releases/latest")
  version = release["tag_name"]
  assets = formula["targets"].map do |target|
    asset = "#{formula['name']}-#{target}.tar.gz"
    url = "https://github.com/#{formula['repo']}/releases/download/#{version}/#{asset}"
    { target: target, url: url, sha256: sha256(release, asset) }
  end

  File.write(File.join(ROOT, "Formula", "#{formula['name']}.rb"), render_formula(formula, version, assets))
  rows << { name: formula["name"], repo: formula["repo"], version: version, desc: formula["desc"] }
  puts "#{formula['name']} -> #{version}"
end

update_readme(rows)
