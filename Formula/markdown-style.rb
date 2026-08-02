class MarkdownStyle < Formula
  desc "Opinionated Markdown linter and formatter"
  homepage "https://github.com/christophgockel/very-good-markdown-style"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/christophgockel/very-good-markdown-style/releases/download/0.2.1/markdown-style-aarch64-apple-darwin.tar.gz"
      sha256 "31772d28119dbf024a9acf291206396d7402be15312f348923634a29d11a9577"
    end
  end

  def install
    bin.install "markdown-style"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/markdown-style --version")
  end
end
