# made by install/homebrew.mjs of the harness: change it there
class Azet < Formula
  desc "AI that does your computer work: spreadsheets, forms, files and code"
  homepage "https://azet.io/products/harness"
  version "3.8.5"
  license :cannot_represent # proprietary (AZET LLC); the work of others inside keeps its licences, see NOTICES.txt

  on_macos do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v3.8.5/azet-3.8.5-darwin-arm64.tar.gz"
      sha256 "15b108189f21124ba3b78e68a40748a815dfae526508b48e279c17785bce6e49"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v3.8.5/azet-3.8.5-darwin-x64.tar.gz"
      sha256 "aeed8e22b32f0cddfbb1f496749b0798962f468039977cf2b702c2c87295b678"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v3.8.5/azet-3.8.5-linux-arm64.tar.gz"
      sha256 "f26621695fa0c5c479a7f63f8d60578fae3e5a19ac6b6c961a24e10887149ca5"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v3.8.5/azet-3.8.5-linux-x64.tar.gz"
      sha256 "d013375fd14eb79a564ae287371c675a623e05dc4952c9f8a7731783a73c37cc"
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
