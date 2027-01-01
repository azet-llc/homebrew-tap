# made by install/homebrew.mjs of the harness: change it there
class Azet < Formula
  desc "AI that does your computer work: spreadsheets, forms, files and code"
  homepage "https://azet.io/products/harness"
  version "3.8.1"
  license :cannot_represent # proprietary (AZET LLC); the work of others inside keeps its licences, see NOTICES.txt

  on_macos do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v3.8.1/azet-3.8.1-darwin-arm64.tar.gz"
      sha256 "399850524759254d57a7d387e58d71b1b247f5a1e7882fbd7376ab00669bb14d"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v3.8.1/azet-3.8.1-darwin-x64.tar.gz"
      sha256 "d02125490f95dd35facee417647edd23e0186620272d8a6319db65418aa3683c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/v3.8.1/azet-3.8.1-linux-arm64.tar.gz"
      sha256 "5a24e328b6aa12bcf72158d102155da0819e4e0b0764abd9f2433093e119bff9"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/v3.8.1/azet-3.8.1-linux-x64.tar.gz"
      sha256 "40651eb5189f64b7e2ec093aac832fe926f849f13ea5d65ec832e0dbec5a64e5"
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
