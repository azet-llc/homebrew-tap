# made by install/homebrew.mjs of the harness: change it there
class Azet < Formula
  desc "AI that gets work done on this computer, by AZET LLC"
  homepage "https://azet.io/products/azet"
  version "2.0.4"
  license :cannot_represent # proprietary (AZET LLC); the work of others inside keeps its licences, see NOTICES.txt

  on_macos do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v2.0.4/azet-2.0.4-darwin-arm64.tar.gz"
      sha256 "36bf1c32e72559ea358c7146676b78ca0395895471458ecbd20b3856b74b5375"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v2.0.4/azet-2.0.4-darwin-x64.tar.gz"
      sha256 "d6a21c2829cd3de3c1d38923d9e30b5c297e4f022e79e829d388349a11ae0203"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v2.0.4/azet-2.0.4-linux-arm64.tar.gz"
      sha256 "b26877336c621b0ade85f70182f6d5f6994bd88fd32006b033ab9edff472863a"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v2.0.4/azet-2.0.4-linux-x64.tar.gz"
      sha256 "72a8f249a08094bf9f12b702df92b4f0fb75f8b4f92467f2fd174ecbc477c42b"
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
