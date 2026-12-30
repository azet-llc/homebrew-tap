# made by install/homebrew.mjs of the harness: change it there
class Azet < Formula
  desc "AI that does your computer work: spreadsheets, forms, files and code"
  homepage "https://azet.io/products/harness"
  version "3.2.0"
  license :cannot_represent # proprietary (AZET LLC); the work of others inside keeps its licences, see NOTICES.txt

  on_macos do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v3.2.0/azet-3.2.0-darwin-arm64.tar.gz"
      sha256 "0afe596e7b81ec25d8dc9fcf23c1973d527e1d1cf891159c3ed2f9a3e68958bf"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v3.2.0/azet-3.2.0-darwin-x64.tar.gz"
      sha256 "3fd5792e385d28698dfc6133a1e8833bffdf0dc887126ead509e125960c6d2a0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v3.2.0/azet-3.2.0-linux-arm64.tar.gz"
      sha256 "f4410172f0a9dbf42a9026eb456d86f6456492b17fc37c44abf7deeb93f38185"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v3.2.0/azet-3.2.0-linux-x64.tar.gz"
      sha256 "227d0ba13b5c8715b9deb218a796a6757cf48e8b63e8140f6fbe32222ba4d546"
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
