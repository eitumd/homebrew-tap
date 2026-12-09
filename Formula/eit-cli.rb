class EitCli < Formula
  desc "CLI tool for EIT services (Statuspage, JitBit, LDAP, BeyondTrust, and more)"
  homepage "https://github.com/eitumd/eit-cli"
  version "0.12.0"

  on_macos do
    on_intel do
      url "https://github.com/eitumd/eit-cli/releases/download/v0.12.0/eit-darwin-amd64.tar.gz"
      sha256 "cb4e812735935ef37671398272d92d94fdf0201278c87b8d74c30c1f13d956cf"
    end
    on_arm do
      url "https://github.com/eitumd/eit-cli/releases/download/v0.12.0/eit-darwin-arm64.tar.gz"
      sha256 "4c8f34f30d1f9e5aecadd5446f6cea8f8c24a3b35c65d2c0fbe2ccfbd6ccce81"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/eitumd/eit-cli/releases/download/v0.12.0/eit-linux-amd64.tar.gz"
      sha256 "ef2df12114c88992e51e920e848aececa67b30beab340fd2622d063c67f694f7"
    end
  end

  def install
    bin.install "eit"
  end

  test do
    assert_match "eit version", shell_output("#{bin}/eit version")
  end
end
