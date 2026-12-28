# made by install/homebrew.mjs of the harness: change it there
class Azet < Formula
  desc "AI that gets work done on this computer, by AZET LLC"
  homepage "https://azet.io/products/azet"
  version "2.1.3"
  license :cannot_represent # proprietary (AZET LLC); the work of others inside keeps its licences, see NOTICES.txt

  on_macos do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v2.1.3/azet-2.1.3-darwin-arm64.tar.gz"
      sha256 "2ed6ea962c11049501dcdc2aab26261d04a4251826d8ded8927821a7d8dc9a32"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v2.1.3/azet-2.1.3-darwin-x64.tar.gz"
      sha256 "b2b9532b2fd3db6611cfc02f60f4132bebb1bdc8488e2b756f7b50a07b06e8ab"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v2.1.3/azet-2.1.3-linux-arm64.tar.gz"
      sha256 "1666a2dd817d959917607db9d28e31b43a87e1977473b924033e99a188a21041"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v2.1.3/azet-2.1.3-linux-x64.tar.gz"
      sha256 "0999fc1e19f0f3d372321152547c9a13948b66804023903468249442c688d0fe"
    end
  end

  def install
    prefix.install "LICENSE.txt", "NOTICES.txt"
    libexec.install Dir["*"]
    bin.install_symlink libexec/"azet"
  end

  def caveats
    <<~EOS
      Start it in the folder with your files:  azet
      In a window, with its own browser and on your phone too:  https://azet.io/download
    EOS
  end

  test do
    assert_match "azet #{version}", shell_output("#{bin}/azet --version")
    assert_path_exists libexec/"bin/azet-agent"
    assert_match "AZET LLC", (prefix/"LICENSE.txt").read
  end
end
