# Generated with JReleaser 1.27.0 at 2026-12-21T21:34:18.383288397Z

class GhLuna < Formula
  desc "A read-only terminal UI for GitHub pull requests and issues"
  homepage "https://github.com/jonesbusy/gh-luna"
  version "0.0.7"
  license "MIT"

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://github.com/jonesbusy/gh-luna/releases/download/0.0.7/gh-luna-0.0.7-linux-aarch_64.zip"
    sha256 "fda601f0fb084383de80eba0f7057aab5e1546226e2adae9d2c5eedd86403da5"
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/jonesbusy/gh-luna/releases/download/0.0.7/gh-luna-0.0.7-linux-x86_64.zip"
    sha256 "f5830c7fb0e12eb25b0944440ca1a64f2b3ccc6df46c0ef69832d4d9e50a0179"
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/jonesbusy/gh-luna/releases/download/0.0.7/gh-luna-0.0.7-osx-aarch_64.zip"
    sha256 "1eef5fbd184fe6451e3b001152a5b4f3d1bad9344509b7ab7f67d30a3a5d349c"
  end


  def install
    libexec.install Dir["*"]
    bin.install_symlink "#{libexec}/bin/gh-luna" => "gh-luna"
  end

  test do
    output = shell_output("#{bin}/gh-luna --version")
    assert_match "0.0.7", output
  end
end
