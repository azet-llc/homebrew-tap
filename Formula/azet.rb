# made by install/homebrew.mjs of the harness: change it there
class Azet < Formula
  desc "AI that gets work done on this computer, by AZET LLC"
  homepage "https://azet.io/products/azet"
  version "2.0.0"
  license :cannot_represent # proprietary (AZET LLC); the work of others inside keeps its licences, see NOTICES.txt

  on_macos do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v2.0.0/azet-2.0.0-darwin-arm64.tar.gz"
      sha256 "295d4476e584a14eaae5b25cfe60805f82f53ad5857c2ac8ca88931be9c1ab5f"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v2.0.0/azet-2.0.0-darwin-x64.tar.gz"
      sha256 "cae227e91e1774885cd07770c5a484289df32e7c9d760ad3c554198cba032faf"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v2.0.0/azet-2.0.0-linux-arm64.tar.gz"
      sha256 "a9bc5cc2757bf9701a5dc9166635f4a568fba7915668628088d3dcebc815bf12"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v2.0.0/azet-2.0.0-linux-x64.tar.gz"
      sha256 "50cd53c5eda4737ec9770a3e541953f456745832fe4aade696e0197d68704d7c"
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
