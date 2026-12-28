# made by install/homebrew.mjs of the harness: change it there
class Azet < Formula
  desc "AI that gets work done on this computer, by AZET LLC"
  homepage "https://azet.io/products/azet"
  version "2.2.0"
  license :cannot_represent # proprietary (AZET LLC); the work of others inside keeps its licences, see NOTICES.txt

  on_macos do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v2.2.0/azet-2.2.0-darwin-arm64.tar.gz"
      sha256 "fc952c1b6c5e402d872d71584662ae2c41de1c18458fc83ef44dd0f91f62a788"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v2.2.0/azet-2.2.0-darwin-x64.tar.gz"
      sha256 "09f9425da0ed72e056d11556a6ad525d736ce7dcafd2fd8b179f30a8624b1568"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v2.2.0/azet-2.2.0-linux-arm64.tar.gz"
      sha256 "21ab82d9a203f3bf94c38e80a1e7a70424e759cf02dee6b43d14fcf6193779a5"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v2.2.0/azet-2.2.0-linux-x64.tar.gz"
      sha256 "be35153a40ef59f58b0be5d4d892dbb91c03bac20e13892ddac0cd7744e0173d"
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
