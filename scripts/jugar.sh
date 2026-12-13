#!/bin/bash
# Abre Cave Story con ventana para jugar a mano.
set -euo pipefail
cd "$(dirname "$0")/../game/CaveStory"

# Carpeta local para partidas y ajustes, dentro de game/ (no se sube a Git).
mkdir -p user

export CAVESTORY_DATA_DIR="$PWD/data"
exec ../../engine/target/release/doukutsu-rs "$@"
