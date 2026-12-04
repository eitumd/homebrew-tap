class EitCli < Formula
  desc "CLI tool for EIT services (Statuspage, JitBit, LDAP, BeyondTrust, and more)"
  homepage "https://github.com/eitumd/eit-cli"
  version "0.10.0"

  on_macos do
    on_intel do
      url "https://github.com/eitumd/eit-cli/releases/download/v0.10.0/eit-darwin-amd64.tar.gz"
      sha256 "e2f651ea2ddaade63a821ff023b568612940c968357a5a9b388bce442ded884c"
    end
    on_arm do
      url "https://github.com/eitumd/eit-cli/releases/download/v0.10.0/eit-darwin-arm64.tar.gz"
      sha256 "8f0852f0b686cdbead63bbeea5f22b2c45e093c96ca87263130ee17d3a04ed10"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/eitumd/eit-cli/releases/download/v0.10.0/eit-linux-amd64.tar.gz"
      sha256 "6c95b7ecb9edc0c809015dab918520e50df2a93a10349bb78f7843cffaa4666a"
    end
  end

  def install
    bin.install "eit"
  end

  test do
    assert_match "eit version", shell_output("#{bin}/eit version")
  end
end
