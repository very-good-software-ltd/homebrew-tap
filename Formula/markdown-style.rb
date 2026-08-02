class MarkdownStyle < Formula
  desc "Opinionated Markdown linter and formatter"
  homepage "https://github.com/christophgockel/very-good-markdown-style"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/christophgockel/very-good-markdown-style/releases/download/0.3.0/markdown-style-aarch64-apple-darwin.tar.gz"
      sha256 "44a4f82850bce40ed2947bb74a17619669c2ba9d86154481cbc070f3d8c23796"
    end
  end

  def install
    bin.install "markdown-style"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/markdown-style --version")
  end
end
