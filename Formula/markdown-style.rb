class MarkdownStyle < Formula
  desc "Opinionated Markdown linter and formatter"
  homepage "https://github.com/very-good-software-ltd/markdown-style"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/very-good-software-ltd/markdown-style/releases/download/0.6.0/markdown-style-aarch64-apple-darwin.tar.gz"
      sha256 "c0a4487f031eb40bc7bf56d51821e2bc76858f650f537818732921eb5ca8459b"
    end
  end

  def install
    bin.install "markdown-style"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/markdown-style --version")
  end
end
