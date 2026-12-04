class EitCli < Formula
  desc "CLI tool for EIT services (Statuspage, JitBit, LDAP, BeyondTrust, and more)"
  homepage "https://github.com/eitumd/eit-cli"
  version "0.6.0"

  on_macos do
    on_intel do
      url "https://github.com/eitumd/eit-cli/releases/download/v0.6.0/eit-darwin-amd64.tar.gz"
      sha256 "bb5f6baa11b7c7437c85951c3950ad9afa1c4976d450463dc75c9c75e8f2a5c1"
    end
    on_arm do
      url "https://github.com/eitumd/eit-cli/releases/download/v0.6.0/eit-darwin-arm64.tar.gz"
      sha256 "6c0fef7fa1b3f931753f7344a1f65180f38811bfd4ce154255f2308120395064"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/eitumd/eit-cli/releases/download/v0.6.0/eit-linux-amd64.tar.gz"
      sha256 "6aeb067b52194db993b1f574cd14c39c8bf7d87494f7d942020d9034805c405e"
    end
  end

  def install
    bin.install "eit"
  end

  test do
    assert_match "eit version", shell_output("#{bin}/eit version")
  end
end
