# made by install/homebrew.mjs of the harness: change it there
class Azet < Formula
  desc "AI that does your computer work: spreadsheets, forms, files and code"
  homepage "https://azet.io/products/harness"
  version "3.8.3"
  license :cannot_represent # proprietary (AZET LLC); the work of others inside keeps its licences, see NOTICES.txt

  on_macos do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v3.8.3/azet-3.8.3-darwin-arm64.tar.gz"
      sha256 "2e31bb5b040069b42505f887c6895dba2071f0c1dcd45f504422f51e58b665aa"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v3.8.3/azet-3.8.3-darwin-x64.tar.gz"
      sha256 "04d851a01d81866b17ba8b7112a13c7c26047472ba2f7e446af9e3c8c8cf92a2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v3.8.3/azet-3.8.3-linux-arm64.tar.gz"
      sha256 "8bc58f02d5329a5c940aaab69c18b26004e13ee120535dd21d20180711b4aebd"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v3.8.3/azet-3.8.3-linux-x64.tar.gz"
      sha256 "06354f364d378ec92008f9aba00c1b4e509f7eea8fbc62a801533bfab771baaa"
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
