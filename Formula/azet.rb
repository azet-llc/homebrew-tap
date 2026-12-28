# made by install/homebrew.mjs of the harness: change it there
class Azet < Formula
  desc "AI that gets work done on this computer, by AZET LLC"
  homepage "https://azet.io/products/azet"
  version "2.1.0"
  license :cannot_represent # proprietary (AZET LLC); the work of others inside keeps its licences, see NOTICES.txt

  on_macos do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v2.1.0/azet-2.1.0-darwin-arm64.tar.gz"
      sha256 "24848c005ef7e1951af79566605b5ee79079969f5051a611ce97fddbb8658120"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v2.1.0/azet-2.1.0-darwin-x64.tar.gz"
      sha256 "8f87227bd3774c9236fa4558a84fb1834a84085d41fe761231a7a310a4c4861c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v2.1.0/azet-2.1.0-linux-arm64.tar.gz"
      sha256 "7fae198245c6b4bf27afb16f588af53743a4fdd2ec874803241ff930bcb1dcd9"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v2.1.0/azet-2.1.0-linux-x64.tar.gz"
      sha256 "6e14ec75c55708a2cfdb80b1c58d27a72d87998ea2b333bccd27311bed46a366"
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
