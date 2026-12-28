# made by install/homebrew.mjs of the harness: change it there
class Azet < Formula
  desc "AI that gets work done on this computer, by AZET LLC"
  homepage "https://azet.io/products/azet"
  version "2.1.1"
  license :cannot_represent # proprietary (AZET LLC); the work of others inside keeps its licences, see NOTICES.txt

  on_macos do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v2.1.1/azet-2.1.1-darwin-arm64.tar.gz"
      sha256 "b24283d7009e3390eb6d34fad96ca43c783747a9f789690810b4a3832ba7d9b2"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v2.1.1/azet-2.1.1-darwin-x64.tar.gz"
      sha256 "1f62883cf147a277c721032ebf565b28b0d9eb8873d7ab43d757c390d796f86b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v2.1.1/azet-2.1.1-linux-arm64.tar.gz"
      sha256 "76d47bb093f0fd837d00961a91bc3f78459f23ea21fb83c57cc685344f37824a"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v2.1.1/azet-2.1.1-linux-x64.tar.gz"
      sha256 "5dc4c4f49b998419dc6a54d856d0925657579f56fb5c2b4607a90a2b62b3eac8"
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
