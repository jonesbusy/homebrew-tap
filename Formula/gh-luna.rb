# Generated with JReleaser 1.27.0 at 2026-12-14T20:07:27.632010831Z

class GhLuna < Formula
  desc "A read-only terminal UI for GitHub pull requests and issues"
  homepage "https://github.com/jonesbusy/gh-luna"
  version "0.0.2"
  license "MIT"

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://github.com/jonesbusy/gh-luna/releases/download/0.0.2/gh-luna-0.0.2-linux-aarch_64.zip"
    sha256 "556edc773034c50bb10045c795c3568703a1c1a84736140a7466862d17c552aa"
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/jonesbusy/gh-luna/releases/download/0.0.2/gh-luna-0.0.2-linux-x86_64.zip"
    sha256 "20ae3560b4563a8be5ca21a0cf6fa6b13217f9446e5083f0a0e2674b261c0a96"
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/jonesbusy/gh-luna/releases/download/0.0.2/gh-luna-0.0.2-osx-aarch_64.zip"
    sha256 "db1b6f8685611c434977f3ab55d29a29a048db740fbf3171ef1dfe235b20861d"
  end


  def install
    libexec.install Dir["*"]
    bin.install_symlink "#{libexec}/bin/gh-luna" => "gh-luna"
  end

  test do
    output = shell_output("#{bin}/gh-luna --version")
    assert_match "0.0.2", output
  end
end
