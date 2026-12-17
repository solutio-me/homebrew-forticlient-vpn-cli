# Processo de release do `forticlient-vpn-cli`

Dois repositórios:
- [`solutio-me/forticlient-vpn-cli`](https://github.com/solutio-me/forticlient-vpn-cli) — o código do CLI (comando `fctvpn`).
- `solutio-me/homebrew-forticlient-vpn-cli` (este) — o tap com a `Formula/forticlient-vpn-cli.rb`.

## Passos para cortar a versão `X.Y.Z`

1. No repo `solutio-me/forticlient-vpn-cli`, com tudo commitado em `main` e a
   suíte verde (`zsh tests/run.zsh`), confirma que `bin/fctvpn` reporta a versão certa:
   ```sh
   ./bin/fctvpn --version        # deve dizer: fctvpn X.Y.Z
   ```
   (a versão está em `readonly VPN_CLI_VERSION="X.Y.Z"` no topo de `bin/fctvpn`.)

2. Cria a tag e a release no GitHub:
   ```sh
   gh release create vX.Y.Z --repo solutio-me/forticlient-vpn-cli --title "forticlient-vpn-cli X.Y.Z" --notes "..."
   ```

3. Calcula o `sha256` do tarball da release:
   ```sh
   curl -fsSL https://github.com/solutio-me/forticlient-vpn-cli/archive/refs/tags/vX.Y.Z.tar.gz \
     | shasum -a 256
   ```

4. Neste tap, atualiza `Formula/forticlient-vpn-cli.rb`:
   - `url`  → `https://github.com/solutio-me/forticlient-vpn-cli/archive/refs/tags/vX.Y.Z.tar.gz`
   - `sha256` → o valor do passo 3
   e commita:
   ```sh
   git commit -am "forticlient-vpn-cli X.Y.Z"
   git push
   ```

5. Valida numa máquina limpa (ou localmente):
   ```sh
   brew update
   brew upgrade forticlient-vpn-cli        # ou: brew install forticlient-vpn-cli
   brew test  solutio-me/forticlient-vpn-cli/forticlient-vpn-cli
   brew audit --strict solutio-me/forticlient-vpn-cli/forticlient-vpn-cli
   ```

## Notas

- O nome do pacote/fórmula é `forticlient-vpn-cli`; o comando instalado chama-se
  `fctvpn` (vem de `bin/fctvpn`). Até à 0.19.0 o comando chamava-se `vpn` — renomear
  o binário é mudança incompatível, por isso subiu a minor (0.20.0).
- Dependência de runtime: `swiftc` (Command Line Tools do Xcode), usado para
  compilar `libexec/fct-msg.swift` no primeiro uso. Está em `caveats`, não em
  `depends_on` (é fornecido pelo macOS/Xcode, não pelo Homebrew).
- O tarball auto-gerado do GitHub traz o diretório-raiz com o nome do repo
  (`forticlient-vpn-cli-X.Y.Z/`); se o repo for renomeado, ou se o GitHub algum
  dia alterar o checksum, basta repetir o passo 3 e atualizar o `sha256`.
