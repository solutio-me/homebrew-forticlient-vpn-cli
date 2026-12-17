# FortiClient CLI by Solutio — tap Homebrew

Tap Homebrew para o [`forticlient-vpn-cli`](https://github.com/solutio-me/forticlient-vpn-cli) —
o CLI `fctvpn` que liga, desliga e consulta uma VPN FortiClient no macOS por comando.

> O pacote chama-se `forticlient-vpn-cli`; o comando instalado chama-se `fctvpn`
> (a partir da 0.20.0 — antes era `vpn`).

## Instalação

```sh
brew tap solutio-me/forticlient-vpn-cli
brew trust solutio-me/forticlient-vpn-cli   # Homebrew 7 pede confianca em taps de terceiros
brew install forticlient-vpn-cli
```

(ou, num passo: `brew install solutio-me/forticlient-vpn-cli/forticlient-vpn-cli`)

Depois: `fctvpn help`. O `fctvpn` compila um auxiliar Swift no primeiro uso, por
isso precisa das Command Line Tools do Xcode (`xcode-select --install`).

## Cortar uma nova versão

Ver [RELEASING.md](RELEASING.md).
