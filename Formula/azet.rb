# made by install/homebrew.mjs of the harness: change it there
class Azet < Formula
  desc "AI that does your computer work: spreadsheets, forms, files and code"
  homepage "https://azet.io/products/harness"
  version "3.3.0"
  license :cannot_represent # proprietary (AZET LLC); the work of others inside keeps its licences, see NOTICES.txt

  on_macos do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v3.3.0/azet-3.3.0-darwin-arm64.tar.gz"
      sha256 "033ebf59f544f488bf4d1df2e8ab805a30727be9c39f88df04aad973d62ad2cd"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v3.3.0/azet-3.3.0-darwin-x64.tar.gz"
      sha256 "4f297a46bfce994332dc5e256c043b9412177a4b6607f4c0df0e76c9e28d3905"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v3.3.0/azet-3.3.0-linux-arm64.tar.gz"
      sha256 "b039ef9c5235c27890c338b27d96184e863f73410390838e834358eb838d84ad"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v3.3.0/azet-3.3.0-linux-x64.tar.gz"
      sha256 "465a58f91fd7053f944064c9b47961edcbb7a3c5005d309639c0f3716bafe554"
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
