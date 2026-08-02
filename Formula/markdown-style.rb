class MarkdownStyle < Formula
  desc "Opinionated Markdown linter and formatter"
  homepage "https://github.com/christophgockel/very-good-markdown-style"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/christophgockel/very-good-markdown-style/releases/download/0.1.0/markdown-style-aarch64-apple-darwin.tar.gz"
      sha256 "6c5e23fac957cc3060e8ff33dfd89e609f2647afb207107ebde7f44f3c3f65d6"
    end
  end

  def install
    bin.install "markdown-style"
  end

  test do
    assert_match "sentence-per-line", shell_output("#{bin}/markdown-style rules")
  end
end
