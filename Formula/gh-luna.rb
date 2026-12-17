# Generated with JReleaser 1.27.0 at 2026-12-17T17:52:40.509213562Z

class GhLuna < Formula
  desc "A read-only terminal UI for GitHub pull requests and issues"
  homepage "https://github.com/jonesbusy/gh-luna"
  version "0.0.5"
  license "MIT"

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://github.com/jonesbusy/gh-luna/releases/download/0.0.5/gh-luna-0.0.5-linux-aarch_64.zip"
    sha256 "4f8b825dee582dc65c835eb4dad51dfe4b6149c6d8211a24775d16058f1c6188"
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/jonesbusy/gh-luna/releases/download/0.0.5/gh-luna-0.0.5-linux-x86_64.zip"
    sha256 "96c5d787fdc6733189c40638b5f416c1316d43cc4a74d2abc3d464f5a3a47c00"
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/jonesbusy/gh-luna/releases/download/0.0.5/gh-luna-0.0.5-osx-aarch_64.zip"
    sha256 "961752c08edfb8063197d5d3668d01b01a720ac69e83c2d0cabb6805c5430fed"
  end


  def install
    libexec.install Dir["*"]
    bin.install_symlink "#{libexec}/bin/gh-luna" => "gh-luna"
  end

  test do
    output = shell_output("#{bin}/gh-luna --version")
    assert_match "0.0.5", output
  end
end
