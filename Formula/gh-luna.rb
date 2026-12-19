# Generated with JReleaser 1.27.0 at 2026-12-19T19:00:04.262965126Z

class GhLuna < Formula
  desc "A read-only terminal UI for GitHub pull requests and issues"
  homepage "https://github.com/jonesbusy/gh-luna"
  version "0.0.6"
  license "MIT"

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://github.com/jonesbusy/gh-luna/releases/download/0.0.6/gh-luna-0.0.6-linux-aarch_64.zip"
    sha256 "ebeae7c8f6b4dab22d61b1fa4d7f7faf171cb8dcb365c19331610d116830fa77"
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/jonesbusy/gh-luna/releases/download/0.0.6/gh-luna-0.0.6-linux-x86_64.zip"
    sha256 "77abf5871c9131a2d35834c32d3d30cf657e706142166b9650db89c5dc758d8a"
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/jonesbusy/gh-luna/releases/download/0.0.6/gh-luna-0.0.6-osx-aarch_64.zip"
    sha256 "13c564c054dff8abce60453ae353a9d2eefac4e38c6a242c3b137452b281f59d"
  end


  def install
    libexec.install Dir["*"]
    bin.install_symlink "#{libexec}/bin/gh-luna" => "gh-luna"
  end

  test do
    output = shell_output("#{bin}/gh-luna --version")
    assert_match "0.0.6", output
  end
end
