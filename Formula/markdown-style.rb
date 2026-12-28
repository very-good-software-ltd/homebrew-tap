class MarkdownStyle < Formula
  desc "Opinionated Markdown linter and formatter"
  homepage "https://github.com/very-good-software-ltd/markdown-style"
  version "0.6.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/very-good-software-ltd/markdown-style/releases/download/0.6.4/markdown-style-aarch64-apple-darwin.tar.gz"
      sha256 "dabd3962eaf1434e27bd65700b73ddae94c0553519ea1c9a8708378ed052788d"
    end
  end

  def install
    bin.install "markdown-style"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/markdown-style --version")
  end
end
