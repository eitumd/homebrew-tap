class EitCli < Formula
  desc "CLI tool for EIT services (Statuspage, JitBit, LDAP, BeyondTrust, and more)"
  homepage "https://github.com/eitumd/eit-cli"
  version "0.13.0"

  on_macos do
    on_intel do
      url "https://github.com/eitumd/eit-cli/releases/download/v0.13.0/eit-darwin-amd64.tar.gz"
      sha256 "a2ec419d74ba19027758ef1237fc20b30c07bfcfea689e11b4dede49feb12515"
    end
    on_arm do
      url "https://github.com/eitumd/eit-cli/releases/download/v0.13.0/eit-darwin-arm64.tar.gz"
      sha256 "7da218b2a90bc4af90b0ee7939448ce1b528dc4214c5bcec665ceef26a3c8d3f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/eitumd/eit-cli/releases/download/v0.13.0/eit-linux-amd64.tar.gz"
      sha256 "557b72451639e67f2de9e2648aa45c2014e5a99afa8c7e31803660d093225da8"
    end
  end

  def install
    bin.install "eit"
  end

  test do
    assert_match "eit version", shell_output("#{bin}/eit version")
  end
end
