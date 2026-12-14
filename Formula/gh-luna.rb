# Generated with JReleaser 1.27.0 at 2026-12-14T13:24:12.934480674Z

class GhLuna < Formula
  desc "A read-only terminal UI for GitHub pull requests and issues"
  homepage "https://github.com/jonesbusy/gh-luna"
  version "0.0.1"
  license "MIT"

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://github.com/jonesbusy/gh-luna/releases/download/v0.0.1/gh-luna-0.0.1-linux-aarch_64.zip"
    sha256 "dcc45f3c3f36b7df40ba48b00b4938a08cdc3e8fcc76c26b9f1baf42cd0b7c86"
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/jonesbusy/gh-luna/releases/download/v0.0.1/gh-luna-0.0.1-linux-x86_64.zip"
    sha256 "620d4371476f84df4535cecce67bc1e7631a68dda158e5e466f83c329f7cb4ac"
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/jonesbusy/gh-luna/releases/download/v0.0.1/gh-luna-0.0.1-osx-aarch_64.zip"
    sha256 "351edd88afe136447a7af4f73aa500c9a8c2faef23a0c97b33746f384c9f44c8"
  end


  def install
    libexec.install Dir["*"]
    bin.install_symlink "#{libexec}/bin/gh-luna" => "gh-luna"
  end

  test do
    output = shell_output("#{bin}/gh-luna --version")
    assert_match "0.0.1", output
  end
end
