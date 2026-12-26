#!/usr/bin/env bash
# =============================================================================
#  Añade esta tienda a ZimaOS usando su API oficial (lo mismo que hace la UI
#  de App Store → Tiendas de la comunidad → +).
#
#  Uso:
#    ./scripts/conectar-zimaos.sh [IP] [URL_STORE_JSON]
#
#  Por defecto: 192.168.1.4 y https://cdn.jsdelivr.net/gh/Slaker19/tienda-zimaos@gh-pages/store.json
#  Pide usuario y contraseña de ZimaOS por teclado; no se guardan en disco.
# =============================================================================
set -euo pipefail

ZIMA="${1:-192.168.1.4}"
STORE_URL="${2:-https://cdn.jsdelivr.net/gh/Slaker19/tienda-zimaos@gh-pages/store.json}"

read -r -p "Usuario de ZimaOS: " ZIMA_USER
read -r -s -p "Contraseña de ZimaOS: " ZIMA_PASS
echo
export ZIMA_USER ZIMA_PASS

LOGIN_BODY="$(python3 - <<'PY'
import json, os
print(json.dumps({"username": os.environ["ZIMA_USER"], "password": os.environ["ZIMA_PASS"]}))
PY
)"

LOGIN_RESPONSE="$(curl -fsS -m 20 -X POST "http://$ZIMA/v1/users/login" \
  -H 'Content-Type: application/json' \
  --data-binary "$LOGIN_BODY")" || { echo "No se pudo iniciar sesión en http://$ZIMA" >&2; exit 1; }

TOKEN="$(python3 -c 'import json,sys; d=json.load(sys.stdin); print(d["data"]["token"]["access_token"])' <<<"$LOGIN_RESPONSE" 2>/dev/null || true)"
if [[ -z "$TOKEN" ]]; then
  echo "La respuesta de ZimaOS no contiene un token. ¿Usuario o contraseña incorrectos?" >&2
  exit 1
fi

export STORE_URL
ADD_BODY="$(python3 - <<'PY'
import json, os
print(json.dumps({"url": os.environ["STORE_URL"]}))
PY
)"

echo ">> Registrando la tienda en http://$ZIMA ..."
# Ojo: ZimaOS espera el token en crudo, sin el prefijo "Bearer".
HTTP_CODE="$(curl -sS -m 60 -o /tmp/zima-store-add.out -w '%{http_code}' \
  -X POST "http://$ZIMA/v3/app_store/repo" \
  -H "Authorization: $TOKEN" \
  -H 'Content-Type: application/json' \
  --data-binary "$ADD_BODY")"
echo "Respuesta HTTP $HTTP_CODE: $(cat /tmp/zima-store-add.out)"
rm -f /tmp/zima-store-add.out

if [[ "$HTTP_CODE" != "200" && "$HTTP_CODE" != "201" ]]; then
  echo "ZimaOS rechazó la tienda. Comprueba que la URL es accesible desde el ZimaOS: $STORE_URL" >&2
  exit 1
fi

echo ">> Tiendas registradas:"
curl -fsS -m 20 "http://$ZIMA/v3/app_store/repo" -H "Authorization: $TOKEN" | python3 -m json.tool | head -60
echo
echo "✔ Abre el App Store de ZimaOS: la tienda debería aparecer como grupo propio."
