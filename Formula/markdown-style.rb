class MarkdownStyle < Formula
  desc "Opinionated Markdown linter and formatter"
  homepage "https://github.com/christophgockel/very-good-markdown-style"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/christophgockel/very-good-markdown-style/releases/download/0.4.0/markdown-style-aarch64-apple-darwin.tar.gz"
      sha256 "c047ed1a95c1947048cfc5eb6dc166c73f3f40b1583d01f4cbd1d4f189415ca9"
    end
  end

  def install
    bin.install "markdown-style"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/markdown-style --version")
  end
end
