class Azet < Formula
  desc "AI coding agent for macOS, by AZET LLC"
  homepage "https://azet.io/products/azet-agent"
  url "https://github.com/azet-llc/azet/releases/download/v0.9.33/azet-0.9.33-darwin.tar.gz"
  sha256 "49433da1d23507375fc8ca6348c07cb17cd5444f206cd008e96d95e59f5c4607"
  license :cannot_represent # proprietary (AZET LLC); third-party parts keep their licenses, see THIRD_PARTY_NOTICES.md

  # shortcut: macOS only; Linux comes with the Linux build
  depends_on :macos

  # azet-agent: the agent runtime
  resource "agent" do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/agent-0.9.2/azet-agent-darwin-arm64.tar.gz"
      sha256 "4afd515885fa7526e181f5dff568bf9cc45dd1cbd8da1b9275d658a9c1c31128"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/agent-0.9.2/azet-agent-darwin-x64.tar.gz"
      sha256 "b99b7f949fad75121315131a0c17c2bbc375e1c85df971e8d7f7494d4677af11"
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
    assert_match "azet 0.9.33", shell_output("#{bin}/azet --version")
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
