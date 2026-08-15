class MarkdownStyle < Formula
  desc "Opinionated Markdown linter and formatter"
  homepage "https://github.com/very-good-software-ltd/markdown-style"
  version "0.6.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/very-good-software-ltd/markdown-style/releases/download/0.6.2/markdown-style-aarch64-apple-darwin.tar.gz"
      sha256 "55122435e0c16c2876471272f949975a7f87c3ce0c0cd1798b5e9e0ce18c9d75"
    end
  end

  def install
    bin.install "markdown-style"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/markdown-style --version")
  end
end
