# Generated with JReleaser 1.27.0 at 2026-12-15T16:11:38.966128497Z

class GhLuna < Formula
  desc "A read-only terminal UI for GitHub pull requests and issues"
  homepage "https://github.com/jonesbusy/gh-luna"
  version "0.0.3"
  license "MIT"

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://github.com/jonesbusy/gh-luna/releases/download/0.0.3/gh-luna-0.0.3-linux-aarch_64.zip"
    sha256 "d634de0289b501f395f255eb27e6f63bafea3ccedb3bad65cbe3ce957796d8d7"
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/jonesbusy/gh-luna/releases/download/0.0.3/gh-luna-0.0.3-linux-x86_64.zip"
    sha256 "12476918f7d36f51345727311f3bacda1df198189dc2059cfd83bd52f399398b"
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/jonesbusy/gh-luna/releases/download/0.0.3/gh-luna-0.0.3-osx-aarch_64.zip"
    sha256 "372deb306a8f832d6462cd283fda4f9c8d7c17cc9600e02e6900c317eb164f56"
  end


  def install
    libexec.install Dir["*"]
    bin.install_symlink "#{libexec}/bin/gh-luna" => "gh-luna"
  end

  test do
    output = shell_output("#{bin}/gh-luna --version")
    assert_match "0.0.3", output
  end
end
