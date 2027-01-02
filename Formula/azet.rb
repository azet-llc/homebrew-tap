# made by install/homebrew.mjs of the harness: change it there
class Azet < Formula
  desc "AI that does your computer work: spreadsheets, forms, files and code"
  homepage "https://azet.io/products/harness"
  version "3.8.6"
  license :cannot_represent # proprietary (AZET LLC); the work of others inside keeps its licences, see NOTICES.txt

  on_macos do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v3.8.6/azet-3.8.6-darwin-arm64.tar.gz"
      sha256 "2e7e2aea0b801dd3f7161452d31996c743cf87dbecf6dffb257782efbb82c86e"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v3.8.6/azet-3.8.6-darwin-x64.tar.gz"
      sha256 "ef399edc74fd6c3b0b7e4bd8c7be0f5b43f8bc9d7be5bb5654203195411934df"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v3.8.6/azet-3.8.6-linux-arm64.tar.gz"
      sha256 "1fb7c1022899cdcc3c7ceec7e4b4d18c86290e073b3e0f56be484e437338a039"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v3.8.6/azet-3.8.6-linux-x64.tar.gz"
      sha256 "8df442767526bf5c0b135e01c564e762ceaffa2e351191288593110031975fca"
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
