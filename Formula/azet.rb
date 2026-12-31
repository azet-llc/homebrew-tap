# made by install/homebrew.mjs of the harness: change it there
class Azet < Formula
  desc "AI that does your computer work: spreadsheets, forms, files and code"
  homepage "https://azet.io/products/harness"
  version "3.3.1"
  license :cannot_represent # proprietary (AZET LLC); the work of others inside keeps its licences, see NOTICES.txt

  on_macos do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v3.3.1/azet-3.3.1-darwin-arm64.tar.gz"
      sha256 "75379ff348bd0b455a7aea7b2564917813d6bba6dcc917e0244682e9c3055348"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v3.3.1/azet-3.3.1-darwin-x64.tar.gz"
      sha256 "b8340f2b3fc8c3a24b98da7c7b6d00c7e8fe7fb608fd4db434d573e23cedba03"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v3.3.1/azet-3.3.1-linux-arm64.tar.gz"
      sha256 "df3113910ffd1bffb1c6398f7570bc96d4b332371f01304e128235d2281284d1"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v3.3.1/azet-3.3.1-linux-x64.tar.gz"
      sha256 "04f3c1284039b8388c3c5c37a291227f9765b1abc0e734ae783abd80522390fb"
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
