class Agentplane < Formula
  desc "CLI for auditable coding-agent workflows"
  homepage "https://github.com/basilisk-labs/agentplane"
  version "0.7.14"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/basilisk-labs/agentplane/releases/download/v0.7.14/agentplane-bun-v0.7.14-darwin-arm64.tar.gz"
    sha256 "d80446fff5d8aaf1243c7cb6d62778c3f7a09190ba6afa2b631f2bf24012a3bd"
  elsif OS.mac? && Hardware::CPU.intel?
    url "https://github.com/basilisk-labs/agentplane/releases/download/v0.7.14/agentplane-bun-v0.7.14-darwin-x64.tar.gz"
    sha256 "16289dcb7793aa59384e97ccf5c446d75e1f651c422466d82d6262b733582c9b"
  else
    odie "AgentPlane Homebrew formula currently supports macOS arm64 and x86_64 Bun executable archives"
  end

  livecheck do
    url "https://api.github.com/repos/basilisk-labs/agentplane/releases/latest"
    strategy :json do |json|
      json["tag_name"]&.gsub(/^v/, "")
    end
  end

  def install
    # Homebrew stages inside the archive's single top-level bin directory.
    libexec.install "agentplane"
    bin.install_symlink libexec/"agentplane" => "agentplane"
    bin.install_symlink libexec/"agentplane" => "ap"
  end

  test do
    assert_match "0.7.14", shell_output("#{bin}/agentplane --version")
    assert_match "agentplane", shell_output("#{bin}/agentplane --help")
    assert_match "0.7.14", shell_output("#{bin}/ap --version")
    assert_match "agentplane", shell_output("#{bin}/ap --help")
  end
end
