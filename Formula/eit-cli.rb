class EitCli < Formula
  desc "CLI tool for EIT services (Statuspage, JitBit, LDAP, BeyondTrust, and more)"
  homepage "https://github.com/eitumd/eit-cli"
  version "0.14.0"

  on_macos do
    on_intel do
      url "https://github.com/eitumd/eit-cli/releases/download/v0.14.0/eit-darwin-amd64.tar.gz"
      sha256 "7b163cc19a3a29f4842f64f9ad9ec8b63aa4d50971d9214e3180f822516cc60b"
    end
    on_arm do
      url "https://github.com/eitumd/eit-cli/releases/download/v0.14.0/eit-darwin-arm64.tar.gz"
      sha256 "79d97671913964574f3140ca3a66591c95751c169df25ac0d7c8ea922ef71bc2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/eitumd/eit-cli/releases/download/v0.14.0/eit-linux-amd64.tar.gz"
      sha256 "eefe58dbc72e004b75d2ecb607b3b80006af94144a15130500bbb032cfa4adbf"
    end
  end

  def install
    bin.install "eit"
  end

  test do
    assert_match "eit version", shell_output("#{bin}/eit version")
  end
end
