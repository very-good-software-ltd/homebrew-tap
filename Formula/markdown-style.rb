class MarkdownStyle < Formula
  desc "Opinionated Markdown linter and formatter"
  homepage "https://github.com/christophgockel/very-good-markdown-style"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/christophgockel/very-good-markdown-style/releases/download/0.2.0/markdown-style-aarch64-apple-darwin.tar.gz"
      sha256 "08bd8171c9b25eb1959e3ba29bd4a3c4460d4fc2f4e988aa8ff00b4a27811bb1"
    end
  end

  def install
    bin.install "markdown-style"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/markdown-style --version")
  end
end
