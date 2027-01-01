# made by install/homebrew.mjs of the harness: change it there
class Azet < Formula
  desc "AI that does your computer work: spreadsheets, forms, files and code"
  homepage "https://azet.io/products/harness"
  version "3.6.2"
  license :cannot_represent # proprietary (AZET LLC); the work of others inside keeps its licences, see NOTICES.txt

  on_macos do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v3.6.2/azet-3.6.2-darwin-arm64.tar.gz"
      sha256 "be14e19333b6be09e38d982481dbed9404f32620f6a5f8e24bf91e2e7ef26520"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v3.6.2/azet-3.6.2-darwin-x64.tar.gz"
      sha256 "367cc0cba73879249e101b9639cdb3e2bce599f05376de55ff99f32affb652b3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v3.6.2/azet-3.6.2-linux-arm64.tar.gz"
      sha256 "e5f9ea0c1a569c7cd4c794e855a33c3f336cca4aeafd8b22bc47fd00765e2add"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v3.6.2/azet-3.6.2-linux-x64.tar.gz"
      sha256 "ffd8a88864f35f03cc4aacbfe241533f9ecc7082be7ddea3e88d58d37c83a881"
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
