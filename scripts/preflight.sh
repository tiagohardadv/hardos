#!/bin/bash
set -euo pipefail
echo '== HardOS Lite preflight =='
command -v lb >/dev/null || { echo 'live-build não está instalado'; exit 1; }
command -v debootstrap >/dev/null || { echo 'debootstrap não está instalado'; exit 1; }
command -v xorriso >/dev/null || { echo 'xorriso não está instalado'; exit 1; }
command -v mksquashfs >/dev/null || { echo 'squashfs-tools não está instalado'; exit 1; }
arch="$(dpkg --print-architecture)"
[[ "$arch" == 'amd64' ]] || { echo "Arquitetura não suportada: $arch"; exit 1; }
free_kib="$(df -Pk . | awk 'NR==2 {print $4}')"
min_kib="$(( ${HARDOS_MIN_FREE_GIB:-7} * 1024 * 1024 ))"
if (( free_kib < min_kib )); then
  echo "Espaço livre insuficiente: $((free_kib / 1024 / 1024)) GiB; necessário: ${HARDOS_MIN_FREE_GIB:-7} GiB"
  exit 1
fi
echo 'Pré-verificação concluída.'
