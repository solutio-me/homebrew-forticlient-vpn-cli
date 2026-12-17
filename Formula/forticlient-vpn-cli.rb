class ForticlientVpnCli < Formula
  desc "CLI para macOS que liga, desliga e consulta uma VPN FortiClient por comando"
  homepage "https://github.com/solutio-me/forticlient-vpn-cli"
  url "https://github.com/solutio-me/forticlient-vpn-cli/archive/refs/tags/v0.20.0.tar.gz"
  sha256 "dbc184821fa7c6c48a946b381e92af283e097c3a545c50b1a2e2f95d452e0699"
  license "MIT"

  def install
    # O `fctvpn` localiza o auxiliar por ${0:A:h:h}/libexec; preservar bin/ + libexec/.
    prefix.install "bin", "libexec"
    doc.install "README.md", "config.example"
  end

  def caveats
    <<~EOS
      O `fctvpn` compila um auxiliar Swift (libexec/fct-msg.swift) no primeiro uso.
      Precisa do `swiftc` das Command Line Tools do Xcode:
        xcode-select --install
    EOS
  end

  test do
    assert_match "fctvpn #{version}", shell_output("#{bin}/fctvpn --version")
  end
end
