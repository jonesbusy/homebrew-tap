# Generated with JReleaser 1.27.0 at 2026-12-30T15:58:30.903552113Z

class GhLuna < Formula
  desc "A read-only terminal UI for GitHub pull requests and issues"
  homepage "https://github.com/jonesbusy/gh-luna"
  version "0.0.12"
  license "MIT"

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://github.com/jonesbusy/gh-luna/releases/download/0.0.12/gh-luna-0.0.12-linux-aarch_64.zip"
    sha256 "5fccadb3a9b6d4b87664f56f1145d3ab1756a26d44fdd0b3a0ddb1484a1cc84b"
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/jonesbusy/gh-luna/releases/download/0.0.12/gh-luna-0.0.12-linux-x86_64.zip"
    sha256 "d6bd97df6c313722af73899408c5ef19f5e82986c93e89d4f49d02d23cc60255"
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/jonesbusy/gh-luna/releases/download/0.0.12/gh-luna-0.0.12-osx-aarch_64.zip"
    sha256 "94be4b5dcbc15a51063fdde89bb568a10d7cec2c9aca1e5fa3ad8e8544bbeb8c"
  end


  def install
    libexec.install Dir["*"]
    bin.install_symlink "#{libexec}/bin/gh-luna" => "gh-luna"
  end

  test do
    output = shell_output("#{bin}/gh-luna --version")
    assert_match "0.0.12", output
  end
end
