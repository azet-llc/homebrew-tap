# made by install/homebrew.mjs of the harness: change it there
class Azet < Formula
  desc "AI that gets work done on this computer, by AZET LLC"
  homepage "https://azet.io/products/azet"
  version "2.2.1"
  license :cannot_represent # proprietary (AZET LLC); the work of others inside keeps its licences, see NOTICES.txt

  on_macos do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v2.2.1/azet-2.2.1-darwin-arm64.tar.gz"
      sha256 "2d2694c661abb142ff06e8706f23f59a695a7319462dcc5ab3236ba743a69138"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v2.2.1/azet-2.2.1-darwin-x64.tar.gz"
      sha256 "53d09c343bb7dc5baa01b9d1368b34978726b587058260d7532cb0ef59aa98ca"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v2.2.1/azet-2.2.1-linux-arm64.tar.gz"
      sha256 "ffa2124e8a92074e2a524fd971e950e909d6445c16aba743b550e9c5a2746ae1"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v2.2.1/azet-2.2.1-linux-x64.tar.gz"
      sha256 "7d37341d7ba2a3ef4a4e47fc95abd6db8f29108f7ee6eddaca993d7f0d27195e"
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
