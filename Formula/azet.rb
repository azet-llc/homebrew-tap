# made by install/homebrew.mjs of the harness: change it there
class Azet < Formula
  desc "AI that gets work done on this computer, by AZET LLC"
  homepage "https://azet.io/products/azet"
  version "2.4.0"
  license :cannot_represent # proprietary (AZET LLC); the work of others inside keeps its licences, see NOTICES.txt

  on_macos do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v2.4.0/azet-2.4.0-darwin-arm64.tar.gz"
      sha256 "a1f625633f606923c126ec686b06628808bcb48b6190bff1e2f338434da8156d"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v2.4.0/azet-2.4.0-darwin-x64.tar.gz"
      sha256 "3ad3a1ca5125423d9865bca2a970fd6b7f79643a03aafd6c93edbed4bb22df15"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v2.4.0/azet-2.4.0-linux-arm64.tar.gz"
      sha256 "9bee9d6efdcceb092c731a259dd300b800e31b891af0f9f25017872cf85f983a"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v2.4.0/azet-2.4.0-linux-x64.tar.gz"
      sha256 "b55ed6b2b96e19fa810e7b32ed6cb1f495d7bf17e1e4c0d749389a3b84362400"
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
