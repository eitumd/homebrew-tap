class EitCli < Formula
  desc "CLI tool for EIT services (Statuspage, JitBit, LDAP, BeyondTrust, and more)"
  homepage "https://github.com/eitumd/eit-cli"
  version "0.13.1"

  on_macos do
    on_intel do
      url "https://github.com/eitumd/eit-cli/releases/download/v0.13.1/eit-darwin-amd64.tar.gz"
      sha256 "d5428555a3878cbf02fa6d119328c222bb54495cd720e39b20a5b18298063f0d"
    end
    on_arm do
      url "https://github.com/eitumd/eit-cli/releases/download/v0.13.1/eit-darwin-arm64.tar.gz"
      sha256 "4c9cbb99057470697a3e967e7bf3d4b7fd7192d8803f3f8f94f6823c1d1ae733"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/eitumd/eit-cli/releases/download/v0.13.1/eit-linux-amd64.tar.gz"
      sha256 "c95cee02fbf4035c2086cbe4d3e1be11a1fb15405ad53194695dcf9bca3a00b7"
    end
  end

  def install
    bin.install "eit"
  end

  test do
    assert_match "eit version", shell_output("#{bin}/eit version")
  end
end
