# made by install/homebrew.mjs of the harness: change it there
class Azet < Formula
  desc "AI that does your computer work: spreadsheets, forms, files and code"
  homepage "https://azet.io/products/harness"
  version "3.8.9"
  license :cannot_represent # proprietary (AZET LLC); the work of others inside keeps its licences, see NOTICES.txt

  on_macos do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v3.8.9/azet-3.8.9-darwin-arm64.tar.gz"
      sha256 "74ab531637b09f7fe31104316a6b68daf1553ba307891ea9996f70191a22277e"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v3.8.9/azet-3.8.9-darwin-x64.tar.gz"
      sha256 "ff150d85b7f6e2e1fa16bd28fb77a584dcface64ae8ebf2d7ac63cca5430fd58"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v3.8.9/azet-3.8.9-linux-arm64.tar.gz"
      sha256 "cc0927c1312434f4b7930241fb43a8c1e9cea82f97ee2c4ef6c44b6a96164fcc"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v3.8.9/azet-3.8.9-linux-x64.tar.gz"
      sha256 "571090bc86f60f1b228a550c0437f4eff1f141ac013ab17608471e148d7a2728"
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
