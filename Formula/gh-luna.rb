# Generated with JReleaser 1.27.0 at 2026-12-27T22:02:31.768084765Z

class GhLuna < Formula
  desc "A read-only terminal UI for GitHub pull requests and issues"
  homepage "https://github.com/jonesbusy/gh-luna"
  version "0.0.10"
  license "MIT"

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://github.com/jonesbusy/gh-luna/releases/download/0.0.10/gh-luna-0.0.10-linux-aarch_64.zip"
    sha256 "78e9f93c1c4513c351ae4bc7c8487beb5d5b77b338935f5e77cdf56ff18cb997"
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/jonesbusy/gh-luna/releases/download/0.0.10/gh-luna-0.0.10-linux-x86_64.zip"
    sha256 "7df53f1fdd47ff58323f479678d2f4dcfef8bb9996fb5ca4452c9d2a8ac5c87a"
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/jonesbusy/gh-luna/releases/download/0.0.10/gh-luna-0.0.10-osx-aarch_64.zip"
    sha256 "535faa6fadd040bb92c05134bfdb4f26776c4109397e0a52519af067f9be5ea8"
  end


  def install
    libexec.install Dir["*"]
    bin.install_symlink "#{libexec}/bin/gh-luna" => "gh-luna"
  end

  test do
    output = shell_output("#{bin}/gh-luna --version")
    assert_match "0.0.10", output
  end
end
