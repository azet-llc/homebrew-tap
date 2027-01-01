# made by install/homebrew.mjs of the harness: change it there
class Azet < Formula
  desc "AI that does your computer work: spreadsheets, forms, files and code"
  homepage "https://azet.io/products/harness"
  version "3.7.1"
  license :cannot_represent # proprietary (AZET LLC); the work of others inside keeps its licences, see NOTICES.txt

  on_macos do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v3.7.1/azet-3.7.1-darwin-arm64.tar.gz"
      sha256 "1479519026f058b8a81726ff34e39790b642731053e6b8357f65b63c20ba4643"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v3.7.1/azet-3.7.1-darwin-x64.tar.gz"
      sha256 "bc7dd85faeea97db5f0cfb5a39dbd4f93466b9a2f82e4ba977c7c880284b9ecc"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v3.7.1/azet-3.7.1-linux-arm64.tar.gz"
      sha256 "1df3ba1c7e0187f257722a4754516f786821f278ca49a118f7afa762d13c4c84"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v3.7.1/azet-3.7.1-linux-x64.tar.gz"
      sha256 "7fa25cbb09de449d747fbc954a0480d3792266bf793244da7eb8f580e9db91ae"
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
