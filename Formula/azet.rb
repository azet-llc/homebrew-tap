# made by install/homebrew.mjs of the harness: change it there
class Azet < Formula
  desc "AI that gets work done on this computer, by AZET LLC"
  homepage "https://azet.io/products/azet"
  version "2.3.1"
  license :cannot_represent # proprietary (AZET LLC); the work of others inside keeps its licences, see NOTICES.txt

  on_macos do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v2.3.1/azet-2.3.1-darwin-arm64.tar.gz"
      sha256 "840c108d179862f10119e203329dfef35969062cab9e6913a747b4c4ca4a631d"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v2.3.1/azet-2.3.1-darwin-x64.tar.gz"
      sha256 "5141a25f39287ab38104130d8f4d0e8851ea1cd8caab3584038b7f802f31287f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v2.3.1/azet-2.3.1-linux-arm64.tar.gz"
      sha256 "4ad2e127729ee0f7398279212f00d359dfa224ac7b43340f0b9492ff124db04f"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v2.3.1/azet-2.3.1-linux-x64.tar.gz"
      sha256 "824aaca3c60b503abe4ba5e729661e162c99ee855a1a54b69ddffadeafc69618"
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
