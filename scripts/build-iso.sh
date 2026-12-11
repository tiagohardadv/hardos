#!/bin/bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"
mkdir -p logs
exec > >(tee logs/build.log) 2>&1
echo "Iniciando compilação do HardOS Lite 0.1 em $(date -u +%FT%TZ)"
lb clean --purge || true
bash auto/config
lb build
iso="$(find . -maxdepth 1 -type f \( -name '*.hybrid.iso' -o -name '*.iso' \) | head -n1)"
if [[ -z "$iso" ]]; then echo 'A compilação terminou sem produzir uma ISO.'; exit 1; fi
sha256sum "$iso" | tee "$iso.sha256"
echo "ISO gerada: $iso"
