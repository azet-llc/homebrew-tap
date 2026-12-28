# made by install/homebrew.mjs of the harness: change it there
class Azet < Formula
  desc "AI that gets work done on this computer, by AZET LLC"
  homepage "https://azet.io/products/azet"
  version "2.1.2"
  license :cannot_represent # proprietary (AZET LLC); the work of others inside keeps its licences, see NOTICES.txt

  on_macos do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v2.1.2/azet-2.1.2-darwin-arm64.tar.gz"
      sha256 "17dd61ae62b2ab9792965ad70c3fc7e6d12c52638f6447590a9a2d78c8138dc8"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v2.1.2/azet-2.1.2-darwin-x64.tar.gz"
      sha256 "1c2ce777d21e1a8a80d3635b0f6b69a8d01a27a4462b39da3d91ef59368f0a74"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v2.1.2/azet-2.1.2-linux-arm64.tar.gz"
      sha256 "dbf3443fa42061dda387f7d63f02892f0f5dc1d7035d5c9400be4a9f0fe4a389"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v2.1.2/azet-2.1.2-linux-x64.tar.gz"
      sha256 "84484c87865c718daa0c88dd38d73725ba47a21a817f3e0ac658e773bc50fa8e"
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
