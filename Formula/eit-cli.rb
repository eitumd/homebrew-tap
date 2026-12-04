class EitCli < Formula
  desc "CLI tool for EIT services (Statuspage, JitBit, LDAP, BeyondTrust, and more)"
  homepage "https://github.com/eitumd/eit-cli"
  version "0.8.0"

  on_macos do
    on_intel do
      url "https://github.com/eitumd/eit-cli/releases/download/v0.8.0/eit-darwin-amd64.tar.gz"
      sha256 "8edbb1d5057967ec9739044a7a053b6c5cc1d487803887dd7f50d92017494d97"
    end
    on_arm do
      url "https://github.com/eitumd/eit-cli/releases/download/v0.8.0/eit-darwin-arm64.tar.gz"
      sha256 "f3328925164add4fd21d2076d5a70764787497cde0acda4127a9e1521ea06eec"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/eitumd/eit-cli/releases/download/v0.8.0/eit-linux-amd64.tar.gz"
      sha256 "773fe3c4a8ecbc88207a70cf7b2eb9dcf58f4c86ecf37a2a48dac26fbb48e6d2"
    end
  end

  def install
    bin.install "eit"
  end

  test do
    assert_match "eit version", shell_output("#{bin}/eit version")
  end
end
