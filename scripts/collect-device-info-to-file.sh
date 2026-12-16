#!/data/data/com.termux/files/usr/bin/bash
# Save the read-only device report locally with restrictive permissions.
# Does not access or modify partitions.

set -eu
umask 077

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
OUT_DIR="$ROOT/reports/local"
mkdir -p "$OUT_DIR"

STAMP="$(date '+%Y%m%d-%H%M%S' 2>/dev/null || printf 'unknown-time')"
OUT="$OUT_DIR/device-info-$STAMP.txt"

if [ -e "$OUT" ]; then
  printf '[ERRO] O ficheiro já existe: %s\n' "$OUT" >&2
  exit 1
fi

if ! command -v bash >/dev/null 2>&1; then
  printf '[ERRO] bash não está instalado. Instala com: pkg install bash\n' >&2
  exit 1
fi

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
if ! bash "$SCRIPT_DIR/collect-device-info.sh" > "$OUT"; then
  rm -f "$OUT"
  printf '[ERRO] A recolha falhou; ficheiro incompleto removido.\n' >&2
  exit 1
fi

chmod 600 "$OUT"
printf '[OK] Relatório guardado em: %s\n' "$OUT"
printf '[INFO] Revê o ficheiro antes de partilhar. Não contém uma cópia de firmware.\n'
