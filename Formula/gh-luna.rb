# Generated with JReleaser 1.27.0 at 2026-12-31T20:41:28.154681114Z

class GhLuna < Formula
  desc "A read-only terminal UI for GitHub pull requests and issues"
  homepage "https://github.com/jonesbusy/gh-luna"
  version "0.0.13"
  license "MIT"

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://github.com/jonesbusy/gh-luna/releases/download/0.0.13/gh-luna-0.0.13-linux-aarch_64.zip"
    sha256 "cd2a944f467d6ca66a3322b13b880ee5aed6365c5543af25e2dcf5f992dd5af0"
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/jonesbusy/gh-luna/releases/download/0.0.13/gh-luna-0.0.13-linux-x86_64.zip"
    sha256 "8e031e88086fcc3229e87e498312d3b339b163dfd5c0847026ade840e481ecb5"
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/jonesbusy/gh-luna/releases/download/0.0.13/gh-luna-0.0.13-osx-aarch_64.zip"
    sha256 "e33d066bd26fdc6aee5df1d2f51f47d3757eac400231feb03c5b15ee35906933"
  end


  def install
    libexec.install Dir["*"]
    bin.install_symlink "#{libexec}/bin/gh-luna" => "gh-luna"
  end

  test do
    output = shell_output("#{bin}/gh-luna --version")
    assert_match "0.0.13", output
  end
end
