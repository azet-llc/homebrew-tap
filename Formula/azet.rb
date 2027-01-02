# made by install/homebrew.mjs of the harness: change it there
class Azet < Formula
  desc "AI that does your computer work: spreadsheets, forms, files and code"
  homepage "https://azet.io/products/harness"
  version "3.8.11"
  license :cannot_represent # proprietary (AZET LLC); the work of others inside keeps its licences, see NOTICES.txt

  on_macos do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v3.8.11/azet-3.8.11-darwin-arm64.tar.gz"
      sha256 "95667d31659b982f69848fe15fce5f4b84e77168d5dd852c0312a576177f8653"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v3.8.11/azet-3.8.11-darwin-x64.tar.gz"
      sha256 "735d9edda9a051f79441cc1bd1be3d996d3c3db7109ec583a193dc7f08d19789"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v3.8.11/azet-3.8.11-linux-arm64.tar.gz"
      sha256 "be2675917f312ddc7fdcf0cbba0541a25742ebb1638eda29c456de67d9b6fb5d"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v3.8.11/azet-3.8.11-linux-x64.tar.gz"
      sha256 "f9bb2c17218cbb0816c90203008816eb79bf446c1ae5cc2a4e51a6a1b0201331"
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
