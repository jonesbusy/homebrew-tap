# Generated with JReleaser 1.27.0 at 2026-12-16T19:31:33.367133009Z

class GhLuna < Formula
  desc "A read-only terminal UI for GitHub pull requests and issues"
  homepage "https://github.com/jonesbusy/gh-luna"
  version "0.0.4"
  license "MIT"

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://github.com/jonesbusy/gh-luna/releases/download/0.0.4/gh-luna-0.0.4-linux-aarch_64.zip"
    sha256 "28e64445d49d59e033421db1b6e58e4f181a3b3c3dc09956a54c35ae266effb7"
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/jonesbusy/gh-luna/releases/download/0.0.4/gh-luna-0.0.4-linux-x86_64.zip"
    sha256 "3275426dc2792e7c64aedff2a83d8dc5335cab95f4d0142049ac0d7d84ab0aa1"
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/jonesbusy/gh-luna/releases/download/0.0.4/gh-luna-0.0.4-osx-aarch_64.zip"
    sha256 "3efc7b3ae6ff5f83bfe0cdb0b0372ec5fc389c9d7aed18c8c3daa697298c22ed"
  end


  def install
    libexec.install Dir["*"]
    bin.install_symlink "#{libexec}/bin/gh-luna" => "gh-luna"
  end

  test do
    output = shell_output("#{bin}/gh-luna --version")
    assert_match "0.0.4", output
  end
end
