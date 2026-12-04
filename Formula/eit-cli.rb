class EitCli < Formula
  desc "CLI tool for EIT services (Statuspage, JitBit, LDAP, BeyondTrust, and more)"
  homepage "https://github.com/eitumd/eit-cli"
  version "0.10.3"

  on_macos do
    on_intel do
      url "https://github.com/eitumd/eit-cli/releases/download/v0.10.3/eit-darwin-amd64.tar.gz"
      sha256 "c7cbf7265005de2d1420d4183c70736be44199b366f6be14fa2444c93b789ff3"
    end
    on_arm do
      url "https://github.com/eitumd/eit-cli/releases/download/v0.10.3/eit-darwin-arm64.tar.gz"
      sha256 "9df8b09cfc4d21b79bf92c957831352e74555e20ec28070515de8d7769dec5fe"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/eitumd/eit-cli/releases/download/v0.10.3/eit-linux-amd64.tar.gz"
      sha256 "bc38096c18b7d854ad974b737896bfa8958fd65719744251e3745d7e760e7e50"
    end
  end

  def install
    bin.install "eit"
  end

  test do
    assert_match "eit version", shell_output("#{bin}/eit version")
  end
end
