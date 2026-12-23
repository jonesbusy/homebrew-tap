# Generated with JReleaser 1.27.0 at 2026-12-23T19:19:08.167915064Z

class GhLuna < Formula
  desc "A read-only terminal UI for GitHub pull requests and issues"
  homepage "https://github.com/jonesbusy/gh-luna"
  version "0.0.8"
  license "MIT"

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://github.com/jonesbusy/gh-luna/releases/download/0.0.8/gh-luna-0.0.8-linux-aarch_64.zip"
    sha256 "6ec7851ddca08962bb6c5c8d8089a004c8e4949c5d80ff5093305cf9312fee7b"
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/jonesbusy/gh-luna/releases/download/0.0.8/gh-luna-0.0.8-linux-x86_64.zip"
    sha256 "cfdfd5cb1239c6f8fed8c3a3843afc2b1752c4bb7666ef67f9ba7215f4106e25"
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/jonesbusy/gh-luna/releases/download/0.0.8/gh-luna-0.0.8-osx-aarch_64.zip"
    sha256 "5cc18140f7edb0b230b43caf0f3fa801da961aa1511aa80a65967a34a39b8716"
  end


  def install
    libexec.install Dir["*"]
    bin.install_symlink "#{libexec}/bin/gh-luna" => "gh-luna"
  end

  test do
    output = shell_output("#{bin}/gh-luna --version")
    assert_match "0.0.8", output
  end
end
