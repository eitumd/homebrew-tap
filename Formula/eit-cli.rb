class EitCli < Formula
  desc "CLI tool for EIT services (Statuspage, JitBit, LDAP, BeyondTrust, and more)"
  homepage "https://github.com/eitumd/eit-cli"
  version "0.11.1"

  on_macos do
    on_intel do
      url "https://github.com/eitumd/eit-cli/releases/download/v0.11.1/eit-darwin-amd64.tar.gz"
      sha256 "3207775dc4369fd24c38d4a54bf9537a243d6255d2b326e776acfdc398fb14bc"
    end
    on_arm do
      url "https://github.com/eitumd/eit-cli/releases/download/v0.11.1/eit-darwin-arm64.tar.gz"
      sha256 "a874011c5b9ca07b41e2faa1e1e52d58dc8dbc0aa9e6621c9cd5ccc0d76fd57b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/eitumd/eit-cli/releases/download/v0.11.1/eit-linux-amd64.tar.gz"
      sha256 "9313c492c4b5f9a8f85745834b046981ab8e0b1fe1ac4fd11f31db47690f2f81"
    end
  end

  def install
    bin.install "eit"
  end

  test do
    assert_match "eit version", shell_output("#{bin}/eit version")
  end
end
