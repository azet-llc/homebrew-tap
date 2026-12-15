class Azet < Formula
  desc "AI coding agent for macOS, by AZET LLC"
  homepage "https://azet.io/products/azet-agent"
  url "https://github.com/azet-llc/azet/releases/download/v0.9.29/azet-0.9.29-darwin.tar.gz"
  sha256 "9542c82166bd97a00696f0c0acd208f68a060c1207c7ca9b9a9e8b8ca657e723"
  license :cannot_represent # proprietary (AZET LLC); third-party parts keep their licenses, see THIRD_PARTY_NOTICES.md

  # shortcut: macOS only; Linux comes with the Linux build
  depends_on :macos

  # azet-agent: the agent runtime
  resource "agent" do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/agent-0.9.0/azet-agent-darwin-arm64.tar.gz"
      sha256 "549816ffbba37cc9ccd41b3f8079ece878e3e27d798c52ac8367f83ea508a954"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/agent-0.9.0/azet-agent-darwin-x64.tar.gz"
      sha256 "aa71ff4d3200a65369747107facf36ce30a5d5e0ff91d785acdf7ff4b25f154d"
    end
  end

  def install
    prefix.install "LICENSE", "LICENSE-pi", "THIRD_PARTY_NOTICES.md"
    libexec.install Dir["*", ".system"] # the whole package: a list of names here broke every install from 0.9.19 to 0.9.22
    resource("agent").stage { (libexec/"azet-agent").install Dir["*"] }
    bin.write_exec_script libexec/"azet"
  end

  def caveats
    <<~EOS
      The Mac app (no Terminal needed): https://azet.io/products/azet-agent
      The browser tool uses AZET Desktop when it is installed; otherwise:  brew install agent-browser && agent-browser install
      Terminals in azet app need python3:  xcode-select --install
    EOS
  end

  test do
    assert_match "azet 0.9.29", shell_output("#{bin}/azet --version")
    assert_match "on your phone", shell_output("#{bin}/azet app --help")
    assert_path_exists libexec/"app/index.html"
    assert_path_exists libexec/"app/server.js"
    assert_match "azet", shell_output("#{bin}/azet --help-all")
    assert_path_exists libexec/"sandbox.sb"
    assert_path_exists libexec/"ext/subagent/index.js"
    assert_path_exists libexec/".system"
    assert_path_exists libexec/"acp/azet-acp.js"
    assert_match "AZET LLC", (prefix/"LICENSE").read
    assert_match "Mario Zechner", (prefix/"LICENSE-pi").read
  end
end
