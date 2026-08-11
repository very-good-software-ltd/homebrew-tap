class MarkdownStyle < Formula
  desc "Opinionated Markdown linter and formatter"
  homepage "https://github.com/very-good-software-ltd/markdown-style"
  version "0.5.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/very-good-software-ltd/markdown-style/releases/download/0.5.1/markdown-style-aarch64-apple-darwin.tar.gz"
      sha256 "b4a39eaf3122f957bb1d45cccdcaf36cc5870dfc3b27aeae20d4819b2636c3c9"
    end
  end

  def install
    bin.install "markdown-style"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/markdown-style --version")
  end
end
