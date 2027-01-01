# made by install/homebrew.mjs of the harness: change it there
class Azet < Formula
  desc "AI that does your computer work: spreadsheets, forms, files and code"
  homepage "https://azet.io/products/harness"
  version "3.5.5"
  license :cannot_represent # proprietary (AZET LLC); the work of others inside keeps its licences, see NOTICES.txt

  on_macos do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v3.5.5/azet-3.5.5-darwin-arm64.tar.gz"
      sha256 "e2bd412d2b0a6e8529421105e11cc9d1c6f9ca79a39fc274bf910acaf67a019e"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v3.5.5/azet-3.5.5-darwin-x64.tar.gz"
      sha256 "b079aba8b52c2245b4cde9aef971f48674bd2304108e140ed8b54544ffad2284"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v3.5.5/azet-3.5.5-linux-arm64.tar.gz"
      sha256 "665c6d9e661e5b4f9652ce9b68d4437ff078b208b715d385f5e1afb0086fbc35"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v3.5.5/azet-3.5.5-linux-x64.tar.gz"
      sha256 "7f8da62f078d940e84418e476aac86ecaf47ba2a6cf7725c1679609216aa6759"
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
