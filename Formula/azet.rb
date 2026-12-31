# made by install/homebrew.mjs of the harness: change it there
class Azet < Formula
  desc "AI that does your computer work: spreadsheets, forms, files and code"
  homepage "https://azet.io/products/harness"
  version "3.2.1"
  license :cannot_represent # proprietary (AZET LLC); the work of others inside keeps its licences, see NOTICES.txt

  on_macos do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v3.2.1/azet-3.2.1-darwin-arm64.tar.gz"
      sha256 "4b8657d9a633970b92b78fbf7c00d767e27f80db17cd485a93392cb0364a2eda"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v3.2.1/azet-3.2.1-darwin-x64.tar.gz"
      sha256 "0726e7308e4c5c923ee1b000f70b898fb25d3c67e0db7d098cd8fa1b9b239673"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v3.2.1/azet-3.2.1-linux-arm64.tar.gz"
      sha256 "081351448b278f2fb12fd27fd1b19ca7aaa8898154ea47b81c2c8eff8219f533"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v3.2.1/azet-3.2.1-linux-x64.tar.gz"
      sha256 "72e0af5990fac052df12a8acc5181955693dfa548ebcce91a7f5ecbd91574f24"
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
