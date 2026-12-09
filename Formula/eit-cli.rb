class EitCli < Formula
  desc "CLI tool for EIT services (Statuspage, JitBit, LDAP, BeyondTrust, and more)"
  homepage "https://github.com/eitumd/eit-cli"
  version "0.12.1"

  on_macos do
    on_intel do
      url "https://github.com/eitumd/eit-cli/releases/download/v0.12.1/eit-darwin-amd64.tar.gz"
      sha256 "a5afbc40e460b6149caadcdcc3904ee7c4bc8c9abfe03d1090cd934e5655c08d"
    end
    on_arm do
      url "https://github.com/eitumd/eit-cli/releases/download/v0.12.1/eit-darwin-arm64.tar.gz"
      sha256 "029ffd99cd9d22d012d04a3c8ef59b0966388505f162a7323a9ff084a3b422e2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/eitumd/eit-cli/releases/download/v0.12.1/eit-linux-amd64.tar.gz"
      sha256 "0afb03982e956f48abf11b409cf9df3948028c5377d142c08ad9eaa7f02ff5e8"
    end
  end

  def install
    bin.install "eit"
  end

  test do
    assert_match "eit version", shell_output("#{bin}/eit version")
  end
end
