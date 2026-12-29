# Generated with JReleaser 1.27.0 at 2026-12-29T07:52:43.2442587Z

class GhLuna < Formula
  desc "A read-only terminal UI for GitHub pull requests and issues"
  homepage "https://github.com/jonesbusy/gh-luna"
  version "0.0.11"
  license "MIT"

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://github.com/jonesbusy/gh-luna/releases/download/0.0.11/gh-luna-0.0.11-linux-aarch_64.zip"
    sha256 "422a086c857dfa461cbe4272c3d468d34533574758fc2da26f0c20b042b67513"
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/jonesbusy/gh-luna/releases/download/0.0.11/gh-luna-0.0.11-linux-x86_64.zip"
    sha256 "177510152c55813e44cf6e7708972a34fb903ca71e66a38983dfe074af609eb8"
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/jonesbusy/gh-luna/releases/download/0.0.11/gh-luna-0.0.11-osx-aarch_64.zip"
    sha256 "21f570a762e2e45dd6140e0aca1e6291afb3edf2d7cf5555fa7ba4c1836844f6"
  end


  def install
    libexec.install Dir["*"]
    bin.install_symlink "#{libexec}/bin/gh-luna" => "gh-luna"
  end

  test do
    output = shell_output("#{bin}/gh-luna --version")
    assert_match "0.0.11", output
  end
end
