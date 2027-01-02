# made by install/homebrew.mjs of the harness: change it there
class Azet < Formula
  desc "AI that does your computer work: spreadsheets, forms, files and code"
  homepage "https://azet.io/products/harness"
  version "3.8.10"
  license :cannot_represent # proprietary (AZET LLC); the work of others inside keeps its licences, see NOTICES.txt

  on_macos do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v3.8.10/azet-3.8.10-darwin-arm64.tar.gz"
      sha256 "7c4ad02679147029ec1c9e96a1299f6d673282bb0f3624c927d2b88d2883afa7"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v3.8.10/azet-3.8.10-darwin-x64.tar.gz"
      sha256 "95c95deec14561831c4daec734c47f94b4f2462b4a3b0a1fc2053aceb53fc449"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v3.8.10/azet-3.8.10-linux-arm64.tar.gz"
      sha256 "9933241e2c25fd3460726c18e6e6b4db0d7b8728d7cfbf31957595b8333f32e2"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v3.8.10/azet-3.8.10-linux-x64.tar.gz"
      sha256 "051bf689b743a05bb9d71ec5145614e0bcc8666980dd0edb6fd0dcb886ce7711"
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
