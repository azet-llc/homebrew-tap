# made by install/homebrew.mjs of the harness: change it there
class Azet < Formula
  desc "AI that does your computer work: spreadsheets, forms, files and code"
  homepage "https://azet.io/products/harness"
  version "3.8.12"
  license :cannot_represent # proprietary (AZET LLC); the work of others inside keeps its licences, see NOTICES.txt

  on_macos do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v3.8.12/azet-3.8.12-darwin-arm64.tar.gz"
      sha256 "c921f7c35de22eeec7520b8b58fa61ba74a8a3119febb7f9618d67dcb07492b4"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v3.8.12/azet-3.8.12-darwin-x64.tar.gz"
      sha256 "96e84b506312439f99ea459360e7d2d9fe09a32f0db0ca7a6ecdce258492ad8c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v3.8.12/azet-3.8.12-linux-arm64.tar.gz"
      sha256 "ad4acd7816974fbc0573b395c1c728b27f7661a70a1aa3a41cbee7dbc5b5df0a"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v3.8.12/azet-3.8.12-linux-x64.tar.gz"
      sha256 "1f8b7aab869576b5a014a0308555d74567ffcc23e9ce1aaf5fee24a74a47b050"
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
