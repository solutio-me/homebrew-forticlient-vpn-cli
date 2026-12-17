# homebrew-vpn

Tap Homebrew para o CLI [`vpn`](https://github.com/solutio-me/vpn) — liga,
desliga e consulta uma VPN FortiClient no macOS por comando.

## Instalação

```sh
brew tap solutio-me/vpn
brew trust solutio-me/vpn   # Homebrew 7 pede confianca em taps de terceiros
brew install vpn
```

(ou, num passo: `brew install solutio-me/vpn/vpn`)

Depois: `vpn help`. O `vpn` compila um auxiliar Swift no primeiro uso, por isso
precisa das Command Line Tools do Xcode (`xcode-select --install`).

## Cortar uma nova versão

Ver [RELEASING.md](RELEASING.md).
