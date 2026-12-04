class EitCli < Formula
  desc "CLI tool for EIT services (Statuspage, JitBit, LDAP, BeyondTrust, and more)"
  homepage "https://github.com/eitumd/eit-cli"
  version "0.10.2"

  on_macos do
    on_intel do
      url "https://github.com/eitumd/eit-cli/releases/download/v0.10.2/eit-darwin-amd64.tar.gz"
      sha256 "c63a1ded5f9922c97b1cb04ad3bd377bced63f9f28fd8845c3aab8c114728f67"
    end
    on_arm do
      url "https://github.com/eitumd/eit-cli/releases/download/v0.10.2/eit-darwin-arm64.tar.gz"
      sha256 "5b66eb1c6a0f7ec677abe415e54a0443dae05031cf8b3376900c85192114018f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/eitumd/eit-cli/releases/download/v0.10.2/eit-linux-amd64.tar.gz"
      sha256 "1e917e54757f80b1ddb1698d93da4298dc8a8693b2a7b0c1d229e43fc13611d0"
    end
  end

  def install
    bin.install "eit"
  end

  test do
    assert_match "eit version", shell_output("#{bin}/eit version")
  end
end
