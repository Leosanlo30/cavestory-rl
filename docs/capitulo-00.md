# Capítulo 0: qué construimos y cómo aprende

Estamos construyendo un modelo de IA que aprenda a vencer jefes en Cave Story. El agente
es una sola red neuronal, que aprende con aprendizaje por refuerzo (RL).

![Introducción de Cave Story ejecutándose en el Mac](img/00-inicio.png)

## Por qué RL con PPO

Un método evolutivo se fija solo en el resultado final. RL aprende de cada decisión y
suele necesitar menos partidas [1][2]. PPO hace que, al aprender algo nuevo, la red cambie
poco a poco y no de golpe [3][4].

Lo evolutivo también funciona: en Atari igualó a un algoritmo de RL (A3C) en la mayoría de
los juegos, usando entre 3 y 10 veces más datos [2].

## El ciclo

El **entorno** es el juego con todas sus reglas. El **estado** es una foto de un momento:
posiciones de los personajes, balas y plataformas. La IA elige una **acción**, y el juego
devuelve el nuevo estado, la **recompensa** y si terminó la pelea [5].

![Balfrog golpea al jugador, que tiene 44 de 50 de vida](img/00-balfrog.png)

En esta imagen, el estado incluye dónde están Balfrog y el jugador y cuánta vida queda.
La escena se preparó para la captura: el jugador no lleva arma y nadie lo controla.

## La recompensa y el retorno

La **recompensa** son los puntos de un instante. El **retorno** suma los de ahora y los
futuros, y **γ** (gamma) decide cuánto pesan los futuros:

    G_t = r_t + γ·r_(t+1) + γ²·r_(t+2) + ...

Si golpeo al jefe (+1) pero después me hace más daño (−2), quizá no valió la pena:

| γ | Retorno con premios +1, 0, −2 | Qué significa |
|---|---|---|
| 0 | 1 | Solo ve el presente |
| 0,5 | 0,5 | El castigo futuro pesa poco |
| 0,99 | −0,96 | Ve venir el golpe y evita la jugada |

Estos puntos son un ejemplo: la recompensa definitiva aún no está diseñada.

## Cuidado con la recompensa

Si está mal enfocada, la IA hace trampa (*reward hacking*). Si premiáramos cada salto, solo
saltaría, como el bote de OpenAI que chocaba para sumar puntos en vez de terminar la
carrera [6]. Algo parecido le pasó a un robot futbolista premiado por tocar el balón: se
quedó vibrando junto a él [7].

## Las herramientas

| Herramienta | Para qué |
|---|---|
| Rust | Corre el juego, con el motor doukutsu-rs |
| Python | Donde estará nuestro modelo |
| PyO3 | Será el puente entre los dos |
| Git y GitHub | Guardan el historial y lo publican |
| GitHub Actions | Revisa el código en cada cambio |

![Control de calidad en verde en GitHub Actions](img/00-calidad.png)

## Qué medimos

La velocidad importa porque un juego más lento alargaría el entrenamiento.

- **77.097 pasos por segundo**, unas 1.540 veces la velocidad normal (50 por segundo).
- Cómo: 200.000 pasos en la sala de Balfrog, sin gráficos, en un solo proceso y una sola
  ejecución, en un MacBook Air M4.
- Límite: es solo el juego. Con Python y la red será más lento.

Para medir y hacer las capturas se modificó el motor temporalmente; esos cambios se
retiraron después y no están en el repositorio.

## Decisiones

- **Cave Story:** es conocido, gratuito y tiene un motor abierto que funciona sin ventana.
- **PPO:** es estable, y su necesidad de muchas partidas importa menos con un juego rápido.
  Es una primera elección: los benchmarks dirán si fue buena.

## Problemas que salieron

- **Una medición falsa.** La primera prueba dio 430 millones de pasos por segundo. El juego
  no había cargado los niveles y no se simulaba ninguna pelea. Se resolvió ejecutando el
  motor desde la carpeta del juego, para que extrajera los datos de `Doukutsu.exe`.
- **Una captura a oscuras.** La sala empezaba con un fundido en negro que normalmente
  retira el guion de la escena.

## Pendiente

- Practicar los cálculos del retorno. Se retoman en el capítulo de PPO.

## Fuentes

1. Sutton y Barto, [*Reinforcement Learning: An Introduction*](http://incompleteideas.net/book/RLbook2020.pdf), págs. 8, 54 y 55.
2. Salimans y otros, [*Evolution Strategies as a Scalable Alternative to RL*](https://arxiv.org/abs/1703.03864).
3. Schulman y otros, [*Proximal Policy Optimization Algorithms*](https://arxiv.org/abs/1707.06347).
4. OpenAI, [*Spinning Up: PPO*](https://spinningup.openai.com/en/latest/algorithms/ppo.html).
5. Gymnasium, [documentación de `Env`](https://gymnasium.farama.org/api/env/).
6. OpenAI, [*Faulty reward functions in the wild*](https://openai.com/index/faulty-reward-functions/).
7. Ng, Harada y Russell, [*Policy invariance under reward transformations*](https://people.eecs.berkeley.edu/~pabbeel/cs287-fa09/readings/NgHaradaRussell-shaping-ICML1999.pdf), pág. 2.

Cave Story es obra de Daisuke «Pixel» Amaya. Las capturas se usan solo para documentar.
