# made by install/homebrew.mjs of the harness: change it there
class Azet < Formula
  desc "AI that does your computer work: spreadsheets, forms, files and code"
  homepage "https://azet.io/products/harness"
  version "3.4.2"
  license :cannot_represent # proprietary (AZET LLC); the work of others inside keeps its licences, see NOTICES.txt

  on_macos do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v3.4.2/azet-3.4.2-darwin-arm64.tar.gz"
      sha256 "79d8319209380a2e996e98a55a974b01cc2a3a76cdd186b0b6f09946ec829d86"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v3.4.2/azet-3.4.2-darwin-x64.tar.gz"
      sha256 "0f59b57abb3c2541368abbabbb2935045aa8a0b60c330dc2d9e972fa1e0c47b2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v3.4.2/azet-3.4.2-linux-arm64.tar.gz"
      sha256 "b8a8e77eea4d1611f3d807ecc02b7776718635d5b6ca198811ebc22db0ada353"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v3.4.2/azet-3.4.2-linux-x64.tar.gz"
      sha256 "8cc402fec0df97356be0c7a0277d9a95b3f2b3ebb04a0c434f41f4b5b4d90f36"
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
