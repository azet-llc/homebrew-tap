# made by install/homebrew.mjs of the harness: change it there
class Azet < Formula
  desc "AI that does your computer work: spreadsheets, forms, files and code"
  homepage "https://azet.io/products/harness"
  version "3.5.3"
  license :cannot_represent # proprietary (AZET LLC); the work of others inside keeps its licences, see NOTICES.txt

  on_macos do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v3.5.3/azet-3.5.3-darwin-arm64.tar.gz"
      sha256 "402a3ab80c469f74b2eea5b2bea58240bf5c5b897c75917b5c4d5ff79fb85023"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v3.5.3/azet-3.5.3-darwin-x64.tar.gz"
      sha256 "ea70bd4f7dd3e706a877f1fbb21cd1a549fe3277d81c3cc4aba1db8c463f6372"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v3.5.3/azet-3.5.3-linux-arm64.tar.gz"
      sha256 "8cca1d30c97d44debdb75a73efc2d6b83d9baad103849c8b41edd13d1635f8c3"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v3.5.3/azet-3.5.3-linux-x64.tar.gz"
      sha256 "f56e4d9dc62b8e4562e830c43ae1c8f5d22e7b49a15da86c3874501a50b4e9f7"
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
