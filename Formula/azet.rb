# made by install/homebrew.mjs of the harness: change it there
class Azet < Formula
  desc "AI that does your computer work: spreadsheets, forms, files and code"
  homepage "https://azet.io/products/harness"
  version "3.5.6"
  license :cannot_represent # proprietary (AZET LLC); the work of others inside keeps its licences, see NOTICES.txt

  on_macos do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v3.5.6/azet-3.5.6-darwin-arm64.tar.gz"
      sha256 "8deb41ab5d8635e970da6e89281d8bdc9fde00f1467f4326dfe42903d2a8d2af"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v3.5.6/azet-3.5.6-darwin-x64.tar.gz"
      sha256 "605d55a1706534291a56fd5068784db035c40a7f195fe9ddd86008420c4a3dcb"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v3.5.6/azet-3.5.6-linux-arm64.tar.gz"
      sha256 "1b7811a50e2e7ae96e6c7ff369fd585a696466ba094d9b0c1cd64de0212ecaa0"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v3.5.6/azet-3.5.6-linux-x64.tar.gz"
      sha256 "21b5308dfcad85f4319597279b98ec3b3388dd1e9033e6e4654dc43d9fd3ea92"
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
