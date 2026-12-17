class Vpn < Formula
  desc "CLI para macOS que liga, desliga e consulta uma VPN FortiClient por comando"
  homepage "https://github.com/solutio-me/vpn"
  url "https://github.com/solutio-me/vpn/archive/refs/tags/v0.19.0.tar.gz"
  sha256 "473d0cda581e9b37563eb4bb30eafd434306a99d0ef292c9263e7329911549bc"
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
