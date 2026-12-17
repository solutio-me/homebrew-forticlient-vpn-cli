# Processo de release do `vpn`

Dois repositórios:
- [`solutio-me/vpn`](https://github.com/solutio-me/vpn) — o código do CLI.
- `solutio-me/homebrew-vpn` (este) — o tap com a `Formula/vpn.rb`.

## Passos para cortar a versão `X.Y.Z`

1. No repo `solutio-me/vpn`, com tudo commitado em `main` e a suíte verde
   (`zsh tests/run.zsh`), confirma que `bin/vpn` reporta a versão certa:
   ```sh
   ./bin/vpn --version        # deve dizer: vpn X.Y.Z
   ```
   (a versão está em `readonly VPN_CLI_VERSION="X.Y.Z"` no topo de `bin/vpn`.)

2. Cria a tag e a release no GitHub:
   ```sh
   gh release create vX.Y.Z --repo solutio-me/vpn --title "vpn X.Y.Z" --notes "..."
   ```

3. Calcula o `sha256` do tarball da release:
   ```sh
   curl -fsSL https://github.com/solutio-me/vpn/archive/refs/tags/vX.Y.Z.tar.gz \
     | shasum -a 256
   ```

4. Neste tap, atualiza `Formula/vpn.rb`:
   - `url`  → `https://github.com/solutio-me/vpn/archive/refs/tags/vX.Y.Z.tar.gz`
   - `sha256` → o valor do passo 3
   e commita:
   ```sh
   git commit -am "vpn X.Y.Z"
   git push
   ```

5. Valida numa máquina limpa (ou localmente):
   ```sh
   brew update
   brew upgrade vpn        # ou: brew install vpn
   brew test  solutio-me/vpn/vpn
   brew audit --strict solutio-me/vpn/vpn
   ```

## Notas

- Dependência de runtime: `swiftc` (Command Line Tools do Xcode), usado para
  compilar `libexec/fct-msg.swift` no primeiro uso. Está em `caveats`, não em
  `depends_on` (é fornecido pelo macOS/Xcode, não pelo Homebrew).
- Se o GitHub algum dia alterar o checksum do tarball auto-gerado, basta repetir
  o passo 3 e atualizar o `sha256`.
