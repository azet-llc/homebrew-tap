class Azet < Formula
  desc "AI coding agent for macOS, by AZET LLC"
  homepage "https://azet.io/products/azet-agent"
  url "https://github.com/azet-llc/azet/releases/download/v0.9.25/azet-0.9.25-darwin.tar.gz"
  sha256 "6519ba330481aed2a4cc7589ba26d7a4da6300f37bd5ad3e5b9517f6deeaf007"
  license :cannot_represent # proprietary (AZET LLC); third-party parts keep their licenses, see THIRD_PARTY_NOTICES.md

  # shortcut: macOS only; Linux comes with the Linux build
  depends_on :macos

  # azet-agent: the agent runtime
  resource "agent" do
    on_arm do
      url "https://github.com/azet-llc/azet/releases/download/agent-0.8.5/azet-agent-darwin-arm64.tar.gz"
      sha256 "85bb5a4b7a1904fce614cf386ea087f525ddd9daab5e458b42af74017391dc17"
    end
    on_intel do
      url "https://github.com/azet-llc/azet/releases/download/agent-0.8.5/azet-agent-darwin-x64.tar.gz"
      sha256 "74691714bb00ea6b3c3ed085e97b1c3478d5310fd785d58ac53a802f1b9e02d9"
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
    assert_match "azet 0.9.25", shell_output("#{bin}/azet --version")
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
