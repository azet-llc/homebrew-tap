# made by install/homebrew.mjs of the harness: change it there
class Azet < Formula
  desc "AI that does your computer work: spreadsheets, forms, files and code"
  homepage "https://azet.io/products/harness"
  version "3.1.0"
  license :cannot_represent # proprietary (AZET LLC); the work of others inside keeps its licences, see NOTICES.txt

  on_macos do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v3.1.0/azet-3.1.0-darwin-arm64.tar.gz"
      sha256 "b4a3c842ba1e9c558ef2bdf08104baaec5c6924b494480888bdfbb2e827def8a"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v3.1.0/azet-3.1.0-darwin-x64.tar.gz"
      sha256 "ce2860a674916e3092e190394090e9baccbde3e96056e898ecd24a7b8ef7a48d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v3.1.0/azet-3.1.0-linux-arm64.tar.gz"
      sha256 "a829f6e558a59111a194b7a68fbde07a1664f4c388c2b87550c76a17be35b535"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v3.1.0/azet-3.1.0-linux-x64.tar.gz"
      sha256 "d05612db518647d11b1b84675b20f20a82d77df09629ed5754788ebdec58f01c"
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
