# made by install/homebrew.mjs of the harness: change it there
class Azet < Formula
  desc "AI that does your computer work: spreadsheets, forms, files and code"
  homepage "https://azet.io/products/harness"
  version "3.8.0"
  license :cannot_represent # proprietary (AZET LLC); the work of others inside keeps its licences, see NOTICES.txt

  on_macos do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v3.8.0/azet-3.8.0-darwin-arm64.tar.gz"
      sha256 "11f6afc679454fa88c22125722d233f4463699aa246ca8db270c863caf05e963"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v3.8.0/azet-3.8.0-darwin-x64.tar.gz"
      sha256 "33137c4e6f8b45e9c2f3355a59382d986dda1a5129dbc51889dfa08786ba4334"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v3.8.0/azet-3.8.0-linux-arm64.tar.gz"
      sha256 "6a3144a5639720bef0e09156162068604d27e66c49a04d8791413622d619ac12"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v3.8.0/azet-3.8.0-linux-x64.tar.gz"
      sha256 "25f4333cdb96a3faa7d0bb7787e7518802a02ce2dd0904e25de23df20cbf0183"
    end
  end

  def install
    prefix.install "LICENSE.txt", "NOTICES.txt"
    libexec.install Dir["*"]
    bin.install_symlink libexec/"azet"
  end

  def caveats
    <<~EOS
      Open a terminal in the folder with your files and type:  azet
      Want it as an app, on your phone too?  https://azet.io/download
    EOS
  end

  test do
    assert_match "azet #{version}", shell_output("#{bin}/azet --version")
    assert_path_exists libexec/"bin/azet-agent"
    assert_match "AZET LLC", (prefix/"LICENSE.txt").read
  end
end
