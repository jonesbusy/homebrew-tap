# Generated with JReleaser 1.27.0 at 2026-12-19T18:50:40.298799771Z

class GhLuna < Formula
  desc "A read-only terminal UI for GitHub pull requests and issues"
  homepage "https://github.com/jonesbusy/gh-luna"
  version "0.0.56"
  license "MIT"

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://github.com/jonesbusy/gh-luna/releases/download/0.0.56/gh-luna-0.0.56-linux-aarch_64.zip"
    sha256 "d4bfa54c51d0b5bb4b101446f629c9e02eb0eeeee45ead4d53a247dd98bdcbd4"
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/jonesbusy/gh-luna/releases/download/0.0.56/gh-luna-0.0.56-linux-x86_64.zip"
    sha256 "de4bcddb538f2f133d7ad123b929003f89292f99bd68bc152df72218f3882414"
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/jonesbusy/gh-luna/releases/download/0.0.56/gh-luna-0.0.56-osx-aarch_64.zip"
    sha256 "5928c38f092cb89bb973cc768e74bb951ebc6bcb9977feb6492f5e9ace1b9c79"
  end


  def install
    libexec.install Dir["*"]
    bin.install_symlink "#{libexec}/bin/gh-luna" => "gh-luna"
  end

  test do
    output = shell_output("#{bin}/gh-luna --version")
    assert_match "0.0.56", output
  end
end
