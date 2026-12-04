class EitCli < Formula
  desc "CLI tool for EIT services (Statuspage, JitBit, LDAP, BeyondTrust, and more)"
  homepage "https://github.com/eitumd/eit-cli"
  version "0.10.1"

  on_macos do
    on_intel do
      url "https://github.com/eitumd/eit-cli/releases/download/v0.10.1/eit-darwin-amd64.tar.gz"
      sha256 "ad28354a203604c857363af7a29559e8221edd9165f71481df3c510694e30034"
    end
    on_arm do
      url "https://github.com/eitumd/eit-cli/releases/download/v0.10.1/eit-darwin-arm64.tar.gz"
      sha256 "fe3262e63fabfaa4022253c30b55ea493fe9f616da64a1274a25b50e98d1886a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/eitumd/eit-cli/releases/download/v0.10.1/eit-linux-amd64.tar.gz"
      sha256 "b619e42cc7c48d6d33b33c6d7d45a3f5582b86356f19b383fa0b3ba69057c2ce"
    end
  end

  def install
    bin.install "eit"
  end

  test do
    assert_match "eit version", shell_output("#{bin}/eit version")
  end
end
