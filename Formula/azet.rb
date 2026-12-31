# made by install/homebrew.mjs of the harness: change it there
class Azet < Formula
  desc "AI that does your computer work: spreadsheets, forms, files and code"
  homepage "https://azet.io/products/harness"
  version "3.3.3"
  license :cannot_represent # proprietary (AZET LLC); the work of others inside keeps its licences, see NOTICES.txt

  on_macos do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v3.3.3/azet-3.3.3-darwin-arm64.tar.gz"
      sha256 "06df33a66bb8068be19c7dc9985f3da1f5df96ac724c782225a7799719659964"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v3.3.3/azet-3.3.3-darwin-x64.tar.gz"
      sha256 "701e929661f2fc56043d941417c55728087249daa5d895ce760ad0262c008aa5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v3.3.3/azet-3.3.3-linux-arm64.tar.gz"
      sha256 "0af5ecaed6cf4e688bb3afdfaa287c8c87f2307314588b70f6b33d31fd2d189a"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v3.3.3/azet-3.3.3-linux-x64.tar.gz"
      sha256 "affc906c1cf2e9df0623a2a499d14b01405a3a83820ae760cf187ef4d454fb72"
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
