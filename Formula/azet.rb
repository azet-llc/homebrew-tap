# made by install/homebrew.mjs of the harness: change it there
class Azet < Formula
  desc "AI that gets work done on this computer, by AZET LLC"
  homepage "https://azet.io/products/azet"
  version "2.3.0"
  license :cannot_represent # proprietary (AZET LLC); the work of others inside keeps its licences, see NOTICES.txt

  on_macos do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v2.3.0/azet-2.3.0-darwin-arm64.tar.gz"
      sha256 "7b6e2903a19e3041c0d4a1dbe7c9fc29e69caa8dc70ad49757927fa7bad132e7"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v2.3.0/azet-2.3.0-darwin-x64.tar.gz"
      sha256 "8c37113ba38a8e7ce14b0e35a1a2760d3697eb4639aec52d0a2c198e6f527970"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v2.3.0/azet-2.3.0-linux-arm64.tar.gz"
      sha256 "4668236b5bf73d10cfe6fb1477805080b12aa1cf2e81f78656b8e581f41f291f"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v2.3.0/azet-2.3.0-linux-x64.tar.gz"
      sha256 "d48bfc417f2259013832920c6c0486e70e43cb94c69ad00d7b4041590923ddab"
    end
  end

  def install
    prefix.install "LICENSE.txt", "NOTICES.txt"
    libexec.install Dir["*"]
    bin.install_symlink libexec/"azet"
  end

  def caveats
    <<~EOS
      Start it in the folder with your files:  azet
      In a window, with its own browser and on your phone too:  https://azet.io/download
    EOS
  end

  test do
    assert_match "azet #{version}", shell_output("#{bin}/azet --version")
    assert_path_exists libexec/"bin/azet-agent"
    assert_match "AZET LLC", (prefix/"LICENSE.txt").read
  end
end
