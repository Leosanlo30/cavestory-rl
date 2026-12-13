# Cave Story RL

Una IA que aprende a vencer a jefes de Cave Story con aprendizaje por refuerzo.

**Estado:** preparando el entorno. Todavía no hay ningún modelo entrenado.

## Objetivo

Entrenar una sola red neuronal que venza a varios jefes, y medir si lo que aprende
con uno le ayuda con el siguiente.

## Capítulos

- [Capítulo 0: qué construimos y cómo aprende](docs/capitulo-00.md)

## Carpetas

| Carpeta | Contenido |
|---|---|
| `docs/` | El proceso por capítulos: conceptos, decisiones, capturas y fuentes |
| `src/` | Entorno, red neuronal y entrenamiento |
| `scripts/` | Descarga y preparación |
| `engine/` | Motor doukutsu-rs (se descarga, no se incluye) |
| `game/` | Juego original (se descarga, no se incluye) |

## Preparación

```bash
./scripts/descargar.sh
python3 -m venv .venv
.venv/bin/pip install -r requirements.txt
```

Para jugar a mano, compila antes el motor (necesita Rust y CMake):

```bash
(cd engine && cargo build --release)
./scripts/jugar.sh
```

## Control de calidad

Cada push a `main` y cada pull request pasan por GitHub Actions: escaneo de secretos,
lint y formato (`ruff`), tipos (`mypy`) y pruebas (`pytest`). Para ejecutarlo en local:

```bash
.venv/bin/pip install -r requirements-dev.txt
.venv/bin/ruff check . && .venv/bin/ruff format --check . && .venv/bin/mypy && .venv/bin/pytest
```

## Créditos

- Cave Story es obra de Daisuke "Pixel" Amaya. Este repositorio no incluye archivos del juego.
- Motor: [doukutsu-rs](https://github.com/doukutsu-rs/doukutsu-rs), licencia MIT.
