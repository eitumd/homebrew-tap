class EitCli < Formula
  desc "CLI tool for EIT services (Statuspage, JitBit, LDAP, BeyondTrust, and more)"
  homepage "https://github.com/eitumd/eit-cli"
  version "0.6.1"

  on_macos do
    on_intel do
      url "https://github.com/eitumd/eit-cli/releases/download/v0.6.1/eit-darwin-amd64.tar.gz"
      sha256 "aa6a90144a0f0c8a4f2337f3a6d95ac56ec72fa37860263cbaba8564f1d34eb9"
    end
    on_arm do
      url "https://github.com/eitumd/eit-cli/releases/download/v0.6.1/eit-darwin-arm64.tar.gz"
      sha256 "ed5696c7afad832dea5d4787eee9a67fc6e673335cead0b2efc5c625f3bf8a91"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/eitumd/eit-cli/releases/download/v0.6.1/eit-linux-amd64.tar.gz"
      sha256 "27bdd8016cd08a53f2f0dad4474af9a23f3c2dc2cc4109e0e141a3bc2fbecbc3"
    end
  end

  def install
    bin.install "eit"
  end

  test do
    assert_match "eit version", shell_output("#{bin}/eit version")
  end
end
