# made by install/homebrew.mjs of the harness: change it there
class Azet < Formula
  desc "AI that does your computer work: spreadsheets, forms, files and code"
  homepage "https://azet.io/products/harness"
  version "3.3.2"
  license :cannot_represent # proprietary (AZET LLC); the work of others inside keeps its licences, see NOTICES.txt

  on_macos do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v3.3.2/azet-3.3.2-darwin-arm64.tar.gz"
      sha256 "543e7995bffdd01908ef9aeb354d235c5b9fd264cf84c3164a66ff722ed614f9"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v3.3.2/azet-3.3.2-darwin-x64.tar.gz"
      sha256 "8d41259c4f9c9b3b26d30e005860e600d23e521a1c165bf04c7e92e7e89142c1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v3.3.2/azet-3.3.2-linux-arm64.tar.gz"
      sha256 "6e75f817261c30e112cb0682ed7a34e2300003154b19b455df6e8f5d393b07c1"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v3.3.2/azet-3.3.2-linux-x64.tar.gz"
      sha256 "17a8716dcc5ff9e195abd4a6c0c5d268fe7f286fa531c73d98ba747704bb7f7f"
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
