# made by install/homebrew.mjs of the harness: change it there
class Azet < Formula
  desc "AI that does your computer work: spreadsheets, forms, files and code"
  homepage "https://azet.io/products/harness"
  version "3.6.0"
  license :cannot_represent # proprietary (AZET LLC); the work of others inside keeps its licences, see NOTICES.txt

  on_macos do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v3.6.0/azet-3.6.0-darwin-arm64.tar.gz"
      sha256 "3e77efbd355e63daa5d28c8afc66a184be8bd17081b5fd740c77a110378ea5b2"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v3.6.0/azet-3.6.0-darwin-x64.tar.gz"
      sha256 "f3787ceae333e96700ca98d3e90914b4ac722ea54635cded075b326aec58b567"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v3.6.0/azet-3.6.0-linux-arm64.tar.gz"
      sha256 "602591128c64ee510c7fb01fec636829bece4105d97585fa38982b480371c4ce"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v3.6.0/azet-3.6.0-linux-x64.tar.gz"
      sha256 "059eeac58be4922fbdeb2f2de8817bb310a4d58b75283e8fde463dd15316d319"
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
