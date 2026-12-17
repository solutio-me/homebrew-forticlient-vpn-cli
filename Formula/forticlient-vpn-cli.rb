class ForticlientVpnCli < Formula
  desc "CLI para macOS que liga, desliga e consulta uma VPN FortiClient por comando"
  homepage "https://github.com/solutio-me/forticlient-vpn-cli"
  url "https://github.com/solutio-me/forticlient-vpn-cli/archive/refs/tags/v0.19.0.tar.gz"
  sha256 "a14378f4d4cf3e5f1146bd6007432c4a1c5272c47ae71baa273f3ef6b2efd465"
  license "MIT"

  def install
    # O `vpn` localiza o auxiliar por ${0:A:h:h}/libexec; preservar bin/ + libexec/.
    prefix.install "bin", "libexec"
    doc.install "README.md", "config.example"
  end

  def caveats
    <<~EOS
      O `vpn` compila um auxiliar Swift (libexec/fct-msg.swift) no primeiro uso.
      Precisa do `swiftc` das Command Line Tools do Xcode:
        xcode-select --install
    EOS
  end

  test do
    assert_match "vpn #{version}", shell_output("#{bin}/vpn --version")
  end
end
