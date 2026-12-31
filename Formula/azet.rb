# made by install/homebrew.mjs of the harness: change it there
class Azet < Formula
  desc "AI that does your computer work: spreadsheets, forms, files and code"
  homepage "https://azet.io/products/harness"
  version "3.2.2"
  license :cannot_represent # proprietary (AZET LLC); the work of others inside keeps its licences, see NOTICES.txt

  on_macos do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v3.2.2/azet-3.2.2-darwin-arm64.tar.gz"
      sha256 "7718d4f57148783378efb654a18032baec02991be3b5111893b2b593d265eeaa"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v3.2.2/azet-3.2.2-darwin-x64.tar.gz"
      sha256 "ca8bb9fe292f1308a7c3de6d3504791376651c3f9b3325d90dec12e5d6dda08d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v3.2.2/azet-3.2.2-linux-arm64.tar.gz"
      sha256 "6ecad78702fe72ebfec9137adae9a50e454a7b2382eb34426f95e83f6792bede"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v3.2.2/azet-3.2.2-linux-x64.tar.gz"
      sha256 "7bc04e6eea770fada583213ac1fed2a8465e0a6d3c6526ca2c5f70abbb9a60b2"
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
