# made by install/homebrew.mjs of the harness: change it there
class Azet < Formula
  desc "AI that gets work done on this computer, by AZET LLC"
  homepage "https://azet.io/products/azet"
  version "2.0.3"
  license :cannot_represent # proprietary (AZET LLC); the work of others inside keeps its licences, see NOTICES.txt

  on_macos do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v2.0.3/azet-2.0.3-darwin-arm64.tar.gz"
      sha256 "bbe3afe0730712eb8ece6e45adbdf5bc542790ae02f3a0b4d35830a7ba141715"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v2.0.3/azet-2.0.3-darwin-x64.tar.gz"
      sha256 "39848e77972544fbcdd602bb5b58330e8025fd786cca5bc7623827baec836236"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v2.0.3/azet-2.0.3-linux-arm64.tar.gz"
      sha256 "b42fc54b38b032f6ffd76e8b954af3f3209c3fecf54ddd1f152a6e5d58c1f6c6"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v2.0.3/azet-2.0.3-linux-x64.tar.gz"
      sha256 "2b52bc8fb7fcf9b91c2750883af383ff8a5f6610e96c9d8f8bd3ed85856f3473"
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
