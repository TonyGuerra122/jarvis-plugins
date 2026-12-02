#!/usr/bin/env bash
# Valida as pastas de plugins informadas (ex.: plugins/meu_plugin).
# Espelha as regras do cliente (MarketplaceService.cs). Nunca executa nada do pacote baixado.
set -euo pipefail

SDK_VERSION="${SDK_VERSION:-1}"
MAX_BYTES=$((100 * 1024 * 1024))
fail() { echo "::error::$*"; exit 1; }

for dir in "$@"; do
  dir="${dir%/}"
  id="$(basename "$dir")"
  manifest="$dir/manifest.json"
  echo "== $id"

  [ -f "$manifest" ] || fail "$manifest não existe"
  [ "$(jq -r .id "$manifest")" = "$id" ] || fail "o campo id precisa ser igual ao nome da pasta ($id)"
  [ "$(jq -r .sdkVersion "$manifest")" = "$SDK_VERSION" ] || fail "sdkVersion precisa ser $SDK_VERSION"

  repo="$(jq -r .repo "$manifest")"
  url="$(jq -r .url "$manifest")"
  sha="$(jq -r .sha256 "$manifest" | tr 'A-F' 'a-f')"
  case "$url" in
    "https://github.com/$repo/releases/download/"*) ;;
    *) fail "url precisa ser um Release de https://github.com/$repo" ;;
  esac

  tmp="$(mktemp -d)"
  curl -fsSL --max-filesize "$MAX_BYTES" -o "$tmp/pacote.zip" "$url" || fail "não foi possível baixar $url"
  [ "$(sha256sum "$tmp/pacote.zip" | cut -d' ' -f1)" = "$sha" ] || fail "SHA-256 do zip não confere com o manifesto"

  entries="$(unzip -Z1 "$tmp/pacote.zip")"
  if echo "$entries" | grep -Eq '(^/|(^|/)\.\.(/|$)|\\)'; then fail "o zip tem entradas com caminho suspeito"; fi
  echo "$entries" | grep -qx "$id.dll" || fail "$id.dll precisa estar na raiz do zip"
  rm -rf "$tmp"
  echo "ok"
done
