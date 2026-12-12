"""Comprueba que nunca se publiquen archivos del juego ni modelos pesados."""

import subprocess
from pathlib import Path

RAIZ = Path(__file__).resolve().parent.parent
CARPETAS_PRIVADAS = {"game", "engine", "runs", "modelos"}
EXTENSIONES_DEL_JUEGO = {".exe", ".pbm", ".pxm", ".pxe", ".pxa", ".tsc", ".org"}


def archivos_en_git() -> list[Path]:
    salida = subprocess.run(
        ["git", "ls-files", "-z"], cwd=RAIZ, capture_output=True, text=True, check=True
    ).stdout
    return [Path(ruta) for ruta in salida.split("\0") if ruta]


def test_no_hay_archivos_del_juego() -> None:
    prohibidos = [
        ruta
        for ruta in archivos_en_git()
        if ruta.parts[0] in CARPETAS_PRIVADAS or ruta.suffix.lower() in EXTENSIONES_DEL_JUEGO
    ]
    assert prohibidos == []
