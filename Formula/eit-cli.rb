class EitCli < Formula
  desc "CLI tool for EIT services (Statuspage, JitBit, LDAP, BeyondTrust, and more)"
  homepage "https://github.com/eitumd/eit-cli"
  version "0.9.0"

  on_macos do
    on_intel do
      url "https://github.com/eitumd/eit-cli/releases/download/v0.9.0/eit-darwin-amd64.tar.gz"
      sha256 "d7ccc7cf1c88e553fa67057bd6a5c530accfedb7890ed32e488a59596f6be11e"
    end
    on_arm do
      url "https://github.com/eitumd/eit-cli/releases/download/v0.9.0/eit-darwin-arm64.tar.gz"
      sha256 "652cb414094167b40c2e2d8c9f257877bb80be8fb52829e6c56932f7a00db4ad"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/eitumd/eit-cli/releases/download/v0.9.0/eit-linux-amd64.tar.gz"
      sha256 "d36009c607260e1a61ef569f0a55304d19c1b15f43522f73f6abd1295e1af6cc"
    end
  end

  def install
    bin.install "eit"
  end

  test do
    assert_match "eit version", shell_output("#{bin}/eit version")
  end
end
