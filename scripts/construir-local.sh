#!/usr/bin/env bash
# =============================================================================
#  Construye la tienda ZimaOS (protocolo v2) en local con el script oficial de
#  IceWhaleTech/build-appstore-action, la misma salida que genera GitHub Pages.
#
#  Uso:
#    ./scripts/construir-local.sh
#    BASE_URL=https://mi-dominio.example ./scripts/construir-local.sh
#
#  Requisitos: python3, curl, tar. No hace falta pip, Docker ni git.
#  Resultado: ./dist  (sirve para revisar antes de publicar; no se versiona).
# =============================================================================
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
WORK="${TMPDIR:-/tmp}/zima-store-build"
ACTION_REF="${ACTION_REF:-v1}"
BASE_URL="${BASE_URL:-https://cdn.jsdelivr.net/gh/Slaker19/tienda-zimaos@gh-pages}"

mkdir -p "$WORK/action" "$WORK/libs" "$WORK/cache"

if [[ ! -f "$WORK/action/build_appstore.py" || "${REFRESH_BUILD:-0}" == "1" ]]; then
  echo ">> Descargando el script oficial build_appstore.py ($ACTION_REF)..."
  curl -fsSL "https://raw.githubusercontent.com/IceWhaleTech/build-appstore-action/$ACTION_REF/scripts/build_appstore.py" \
    -o "$WORK/action/build_appstore.py"
fi

echo ">> Preparando ruamel.yaml en $WORK/libs..."
python3 - "$WORK/libs" <<'PY'
import io, json, pathlib, sys, urllib.request, zipfile

libs = pathlib.Path(sys.argv[1])
if not (libs / "ruamel" / "yaml").exists():
    meta = json.load(urllib.request.urlopen("https://pypi.org/pypi/ruamel.yaml/json", timeout=30))
    wheels = [u for u in meta["urls"] if u["packagetype"] == "bdist_wheel" and "py3-none-any" in u["filename"]]
    if not wheels:
        raise SystemExit("No se encontró un wheel independiente de plataforma para ruamel.yaml")
    data = urllib.request.urlopen(wheels[0]["url"], timeout=60).read()
    zipfile.ZipFile(io.BytesIO(data)).extractall(libs)
    print(f"   ruamel.yaml {meta['info']['version']} listo")
PY

echo ">> Copiando el repositorio y estampando la versión ($(date -u +%Y.%m.%d))..."
rm -rf "$WORK/src"
mkdir -p "$WORK/src"
tar -C "$ROOT" --exclude=.git --exclude=dist --exclude=.cache -cf - . | tar -C "$WORK/src" -xf -

STAMP="$(date -u +%Y.%m.%d)-local"
python3 - "$WORK/src" "$STAMP" <<'PY'
import pathlib, re, sys

source = pathlib.Path(sys.argv[1])
stamp = sys.argv[2]
for compose in sorted(source.glob("Apps/*/docker-compose.yml")):
    if compose.parent.name in {"webkvm", "webkvm-incus"}:
        continue
    text = compose.read_text(encoding="utf-8")
    new_text, count = re.subn(r'(?m)^  version: .*$', f'  version: "{stamp}"', text)
    if count != 1:
        raise SystemExit(f"No se pudo estampar la versión en {compose} ({count} coincidencias)")
    compose.write_text(new_text, encoding="utf-8")
print(f"   versión estampada: {stamp}")
PY

echo ">> Construyendo la tienda..."
cd "$WORK"
PYTHONPATH="$WORK/libs" python3 "$WORK/action/build_appstore.py" \
  --source "$WORK/src" \
  --output "$ROOT/dist" \
  --base-url "$BASE_URL" \
  --cache-file "$WORK/cache/image-size.json" \
  --digest-cache-file "$WORK/cache/digests.txt" \
  --report-json "$WORK/report.json"

cp "$ROOT/category-list.json" "$ROOT/recommend-list.json" "$ROOT/dist/"

echo
echo "✔ Tienda construida en $ROOT/dist"
echo "  URL base usada: $BASE_URL"
echo "  Entrada para ZimaOS: $BASE_URL/store.json"
echo "  Apps publicadas: $(python3 -c "import json; print(json.load(open('$ROOT/dist/index.json'))['app_count'])")"
