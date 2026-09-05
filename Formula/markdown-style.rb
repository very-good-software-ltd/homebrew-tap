class MarkdownStyle < Formula
  desc "Opinionated Markdown linter and formatter"
  homepage "https://github.com/very-good-software-ltd/markdown-style"
  version "0.6.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/very-good-software-ltd/markdown-style/releases/download/0.6.3/markdown-style-aarch64-apple-darwin.tar.gz"
      sha256 "c1ae7bf1b5c2b80706a1559cc269bd685a04de9df60e545d42fb46e4e83116f8"
    end
  end

  def install
    bin.install "markdown-style"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/markdown-style --version")
  end
end
