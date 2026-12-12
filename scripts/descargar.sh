#!/bin/bash
# Descarga lo que no guardamos en el repositorio: el motor y el juego original.
set -euo pipefail
cd "$(dirname "$0")/.."

# Versión exacta del motor, para que los experimentos sean reproducibles.
MOTOR=5fef23d2017dd5b5381308329c0d0788623bd2bb

[ -d engine ] || git clone https://github.com/doukutsu-rs/doukutsu-rs.git engine
git -C engine checkout -q "$MOTOR"

# Versión gratuita original de Cave Story (2004), con traducción al inglés.
mkdir -p game
[ -f game/cavestoryen.zip ] || curl -L --fail -o game/cavestoryen.zip https://www.cavestory.one/downloads/cavestoryen.zip
[ -d game/CaveStory ] || unzip -q game/cavestoryen.zip -d game
