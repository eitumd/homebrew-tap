class EitCli < Formula
  desc "CLI tool for EIT services (Statuspage, JitBit, LDAP, BeyondTrust, and more)"
  homepage "https://github.com/eitumd/eit-cli"
  version "0.11.0"

  on_macos do
    on_intel do
      url "https://github.com/eitumd/eit-cli/releases/download/v0.11.0/eit-darwin-amd64.tar.gz"
      sha256 "ca8c736afdb3ce74b29b8a0ace3afeb3cc3093eb03f1a95105a7c04dfe501433"
    end
    on_arm do
      url "https://github.com/eitumd/eit-cli/releases/download/v0.11.0/eit-darwin-arm64.tar.gz"
      sha256 "aada099a36f1ab677b6156dae5357e57f9a2448571cbb7d3db70721dc8b8a24f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/eitumd/eit-cli/releases/download/v0.11.0/eit-linux-amd64.tar.gz"
      sha256 "3fc9478a0749fdeeeea75de7a65c23d045ac98863b2e19b6665a4a395fa49ad4"
    end
  end

  def install
    bin.install "eit"
  end

  test do
    assert_match "eit version", shell_output("#{bin}/eit version")
  end
end
