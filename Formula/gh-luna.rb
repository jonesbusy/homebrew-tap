# Generated with JReleaser 1.27.0 at 2026-12-24T21:54:50.777769994Z

class GhLuna < Formula
  desc "A read-only terminal UI for GitHub pull requests and issues"
  homepage "https://github.com/jonesbusy/gh-luna"
  version "0.0.9"
  license "MIT"

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://github.com/jonesbusy/gh-luna/releases/download/0.0.9/gh-luna-0.0.9-linux-aarch_64.zip"
    sha256 "e0109a14e1f317413362b9743811eb47d18dbe248dd8bfacbc578c6878fd663d"
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/jonesbusy/gh-luna/releases/download/0.0.9/gh-luna-0.0.9-linux-x86_64.zip"
    sha256 "e4f780c0e934b6615d40f892940c1c6d0eeaa7f1a137df218ca456d776e6fa9a"
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/jonesbusy/gh-luna/releases/download/0.0.9/gh-luna-0.0.9-osx-aarch_64.zip"
    sha256 "a2bf289640c488dd1038d65b38fceb2f72e6edd9aa78f2934002c8ecd4347690"
  end


  def install
    libexec.install Dir["*"]
    bin.install_symlink "#{libexec}/bin/gh-luna" => "gh-luna"
  end

  test do
    output = shell_output("#{bin}/gh-luna --version")
    assert_match "0.0.9", output
  end
end
