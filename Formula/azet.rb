# made by install/homebrew.mjs of the harness: change it there
class Azet < Formula
  desc "AI that gets work done on this computer, by AZET LLC"
  homepage "https://azet.io/products/azet"
  version "2.5.0"
  license :cannot_represent # proprietary (AZET LLC); the work of others inside keeps its licences, see NOTICES.txt

  on_macos do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v2.5.0/azet-2.5.0-darwin-arm64.tar.gz"
      sha256 "80a9dff386d8ab24a65e95f9f6b83746bc1e99a037a70ff0b84ed5b3ab738451"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v2.5.0/azet-2.5.0-darwin-x64.tar.gz"
      sha256 "6c7c783ed5786670b69897a953d64526aa3d4c9e9103035de9e0fb7b9230116b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v2.5.0/azet-2.5.0-linux-arm64.tar.gz"
      sha256 "18bba3fbb904933869dddbaa3319fcced0e6446f5b56e5bc92dcd9cd383aed57"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v2.5.0/azet-2.5.0-linux-x64.tar.gz"
      sha256 "05e884229f7d74a03b6f7c3a37039875e77998e95b5d525dd30058266db79985"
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
