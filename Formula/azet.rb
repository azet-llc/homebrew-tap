# made by install/homebrew.mjs of the harness: change it there
class Azet < Formula
  desc "AI that gets work done on this computer, by AZET LLC"
  homepage "https://azet.io/products/azet"
  version "3.0.0"
  license :cannot_represent # proprietary (AZET LLC); the work of others inside keeps its licences, see NOTICES.txt

  on_macos do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v3.0.0/azet-3.0.0-darwin-arm64.tar.gz"
      sha256 "a8d7399a7e0bbf4c13bfafde15f1fde2a0290b3e19d32b2c82cc0b286358d45a"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v3.0.0/azet-3.0.0-darwin-x64.tar.gz"
      sha256 "1e62a40e0cbfbeae3d9067aed96233198c53d7461b68fe7fc56f0518fe2f6f4c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v3.0.0/azet-3.0.0-linux-arm64.tar.gz"
      sha256 "423eb29c95f242b41e99b2d9e4b64db5d07fcbbcd2da04a6c1011b0954cd8772"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v3.0.0/azet-3.0.0-linux-x64.tar.gz"
      sha256 "89a7d117776f751a035a948830822fab030fe0f86f58670ecd9cd04f9abdd570"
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
