# made by install/homebrew.mjs of the harness: change it there
class Azet < Formula
  desc "AI that does your computer work: spreadsheets, forms, files and code"
  homepage "https://azet.io/products/harness"
  version "3.4.1"
  license :cannot_represent # proprietary (AZET LLC); the work of others inside keeps its licences, see NOTICES.txt

  on_macos do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v3.4.1/azet-3.4.1-darwin-arm64.tar.gz"
      sha256 "ffd887a56e3616904b97b30d8b4535b1c8b2a546011e33d56b7f7d788ad72669"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v3.4.1/azet-3.4.1-darwin-x64.tar.gz"
      sha256 "fbd6d872e977de65c843160fccc47eb73fd9d6140fd25acd607739b653c29142"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v3.4.1/azet-3.4.1-linux-arm64.tar.gz"
      sha256 "7d8ea9a2cc4303f9936b4a6c70d2c700fc02d11e65ce4eef75b47fa6a03bf220"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v3.4.1/azet-3.4.1-linux-x64.tar.gz"
      sha256 "ef9e379957bb9af99ed1b3bb575b86f8196f69bd9b241e9e6f0669321a2a119d"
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
