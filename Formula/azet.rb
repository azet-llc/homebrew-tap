# made by install/homebrew.mjs of the harness: change it there
class Azet < Formula
  desc "AI that does your computer work: spreadsheets, forms, files and code"
  homepage "https://azet.io/products/harness"
  version "3.5.4"
  license :cannot_represent # proprietary (AZET LLC); the work of others inside keeps its licences, see NOTICES.txt

  on_macos do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v3.5.4/azet-3.5.4-darwin-arm64.tar.gz"
      sha256 "afad5f1242365b189d33db8f09ca2dc1760a34c27045353d8b22480ccbeb531c"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v3.5.4/azet-3.5.4-darwin-x64.tar.gz"
      sha256 "c91f559e10b49d494104e00668d6e0d48adc80b7ebac09d4ae6ed69c74323d29"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v3.5.4/azet-3.5.4-linux-arm64.tar.gz"
      sha256 "dfa1e859ae3a323bc746acadd2d42e98f9ea3a5d8b75ebcceba85ff8fb6fb554"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v3.5.4/azet-3.5.4-linux-x64.tar.gz"
      sha256 "dca1baea23f356b2e4d1e032d93061ec3d1c03b7095f1db0e07b58c408a47a9b"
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
