# made by install/homebrew.mjs of the harness: change it there
class Azet < Formula
  desc "AI that does your computer work: spreadsheets, forms, files and code"
  homepage "https://azet.io/products/harness"
  version "3.7.0"
  license :cannot_represent # proprietary (AZET LLC); the work of others inside keeps its licences, see NOTICES.txt

  on_macos do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v3.7.0/azet-3.7.0-darwin-arm64.tar.gz"
      sha256 "372527153b057b8acb961cfd1043648d368efd21d50116566ffcac9905728326"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v3.7.0/azet-3.7.0-darwin-x64.tar.gz"
      sha256 "0ae5f4efaa81ff5a98e72e18c22bc0e9141ceec4e32683bc42e0675c3ecd3ea2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v3.7.0/azet-3.7.0-linux-arm64.tar.gz"
      sha256 "a6584000d754ae14b93cc25b9d4b93ae9979f09fc133443485332e86753083f8"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v3.7.0/azet-3.7.0-linux-x64.tar.gz"
      sha256 "aa4fbc73eb484f4894dbbc133736e731f0645aa7b51a4764f5d30c1dedb1b2fd"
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
