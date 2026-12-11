#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/.."
lb clean --purge
rm -rf cache chroot binary build.log logs
