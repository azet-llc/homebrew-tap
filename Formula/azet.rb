# made by install/homebrew.mjs of the harness: change it there
class Azet < Formula
  desc "AI that does your computer work: spreadsheets, forms, files and code"
  homepage "https://azet.io/products/harness"
  version "3.6.1"
  license :cannot_represent # proprietary (AZET LLC); the work of others inside keeps its licences, see NOTICES.txt

  on_macos do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v3.6.1/azet-3.6.1-darwin-arm64.tar.gz"
      sha256 "e696b58a92e2330d3206364fad987242c84448b9797fb66f246e7598ddc7a2fa"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v3.6.1/azet-3.6.1-darwin-x64.tar.gz"
      sha256 "aa83863d8182b60d5725894df38d9896ca7a815ef76e32940ad4416db3369745"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v3.6.1/azet-3.6.1-linux-arm64.tar.gz"
      sha256 "4c9d5c5faf176650d8347546dabd2537ea7a83c10c996ce1f41979ea4d5cb87e"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v3.6.1/azet-3.6.1-linux-x64.tar.gz"
      sha256 "7550e1089679ea74930afb71e4f8d15afa0318d75a06f66e93b7fe9392bbfc2e"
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
