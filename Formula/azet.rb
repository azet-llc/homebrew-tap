# made by install/homebrew.mjs of the harness: change it there
class Azet < Formula
  desc "AI that does your computer work: spreadsheets, forms, files and code"
  homepage "https://azet.io/products/harness"
  version "3.5.7"
  license :cannot_represent # proprietary (AZET LLC); the work of others inside keeps its licences, see NOTICES.txt

  on_macos do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v3.5.7/azet-3.5.7-darwin-arm64.tar.gz"
      sha256 "d2fed027cb0bf45b2678305a9c7b04623a0bc99fd257d846d9d426fe7d9739b1"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v3.5.7/azet-3.5.7-darwin-x64.tar.gz"
      sha256 "6ea752f55a021b578c406152103b1b8fc611a16e95698586f992fec4a75c21ca"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v3.5.7/azet-3.5.7-linux-arm64.tar.gz"
      sha256 "7487e491a0e3ac5d039ea7ede79c1ee36bb2daa40202bcc255b2d7f453acde00"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v3.5.7/azet-3.5.7-linux-x64.tar.gz"
      sha256 "0f464dd328826bcb18ab37fb5d8abf9645fc9d8b57b299bb8cafe152e1c12277"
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
