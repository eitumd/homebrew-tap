class EitCli < Formula
  desc "CLI tool for EIT services (Statuspage, JitBit, LDAP, BeyondTrust, and more)"
  homepage "https://github.com/eitumd/eit-cli"
  version "0.7.0"

  on_macos do
    on_intel do
      url "https://github.com/eitumd/eit-cli/releases/download/v0.7.0/eit-darwin-amd64.tar.gz"
      sha256 "08ed05bd3a2a5f89033f238da107c326acbee473f7f87ab72b14c2a64818dd1c"
    end
    on_arm do
      url "https://github.com/eitumd/eit-cli/releases/download/v0.7.0/eit-darwin-arm64.tar.gz"
      sha256 "bfe91a7e087c7f162abda4e783439fdb536f090d0f286c07ceff0043527a97b8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/eitumd/eit-cli/releases/download/v0.7.0/eit-linux-amd64.tar.gz"
      sha256 "fe813c4f4c01101972c241fcd26a768ff39751cc35d3ca506604ef10eb400c46"
    end
  end

  def install
    bin.install "eit"
  end

  test do
    assert_match "eit version", shell_output("#{bin}/eit version")
  end
end
