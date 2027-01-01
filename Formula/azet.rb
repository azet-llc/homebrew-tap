# made by install/homebrew.mjs of the harness: change it there
class Azet < Formula
  desc "AI that does your computer work: spreadsheets, forms, files and code"
  homepage "https://azet.io/products/harness"
  version "3.7.2"
  license :cannot_represent # proprietary (AZET LLC); the work of others inside keeps its licences, see NOTICES.txt

  on_macos do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v3.7.2/azet-3.7.2-darwin-arm64.tar.gz"
      sha256 "0fc0d70db9642943fd7debf42995aa6c28a583502e82303410ec88f575df2d97"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v3.7.2/azet-3.7.2-darwin-x64.tar.gz"
      sha256 "1bdf7f76861c2bac41debeedbf071325be6778ad88c973bbcdb775197f6cfab0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v3.7.2/azet-3.7.2-linux-arm64.tar.gz"
      sha256 "9673ec45e55bbe23b16fd58e774b1750041ec5f4da7bab00cab4f6266296a953"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v3.7.2/azet-3.7.2-linux-x64.tar.gz"
      sha256 "23ab3b2747ef0145e83e7d1972916dea0cd3af9658c4ff5310456f4a7cd44ce9"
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
