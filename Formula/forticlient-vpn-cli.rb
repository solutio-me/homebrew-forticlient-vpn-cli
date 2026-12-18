class ForticlientVpnCli < Formula
  desc "macOS CLI that connects, disconnects and queries a FortiClient VPN by command"
  homepage "https://github.com/solutio-me/forticlient-vpn-cli"
  url "https://github.com/solutio-me/forticlient-vpn-cli/archive/refs/tags/v0.21.0.tar.gz"
  sha256 "6ce9e5cd03199785179283b8c43bb9d4a862795a4ee9946645ae7bfc749b9dc5"
  license "MIT"

  def install
    # `fctvpn` locates the helper via ${0:A:h:h}/libexec; preserve bin/ + libexec/.
    prefix.install "bin", "libexec"
    doc.install "README.md", "config.example"
  end

  def caveats
    <<~EOS
      `fctvpn` compiles a Swift helper (libexec/fct-msg.swift) on first use.
      It needs `swiftc` from the Xcode Command Line Tools:
        xcode-select --install
    EOS
  end

  test do
    assert_match "fctvpn #{version}", shell_output("#{bin}/fctvpn --version")
  end
end
