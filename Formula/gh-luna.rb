# Generated with JReleaser 1.27.0 at 2027-01-02T18:05:58.047923795Z

class GhLuna < Formula
  desc "A read-only terminal UI for GitHub pull requests and issues"
  homepage "https://github.com/jonesbusy/gh-luna"
  version "0.0.14"
  license "MIT"

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://github.com/jonesbusy/gh-luna/releases/download/0.0.14/gh-luna-0.0.14-linux-aarch_64.zip"
    sha256 "28c9ab751509601f05579f27a455a4c79f1cbf75a13172f212b4728f739382c9"
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/jonesbusy/gh-luna/releases/download/0.0.14/gh-luna-0.0.14-linux-x86_64.zip"
    sha256 "afcbd8b759fcdf49e808aaff1a4736f4e595da0c1b8f2386e3570acef5860545"
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/jonesbusy/gh-luna/releases/download/0.0.14/gh-luna-0.0.14-osx-aarch_64.zip"
    sha256 "4e8641dc2f15cec9c28c36041599ec06ee5e74bf09d81f9416928fab149f82f1"
  end


  def install
    libexec.install Dir["*"]
    bin.install_symlink "#{libexec}/bin/gh-luna" => "gh-luna"
  end

  test do
    output = shell_output("#{bin}/gh-luna --version")
    assert_match "0.0.14", output
  end
end
