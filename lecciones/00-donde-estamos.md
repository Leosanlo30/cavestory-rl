# Lección 0: dónde estamos y qué significa cada cosa

## Las fases de un proyecto de ML

1. **Definir el problema** ← estamos aquí
2. Conseguir los datos (en este proyecto: conectar el juego)
3. Construir el modelo (la red neuronal)
4. Entrenar
5. Evaluar
6. Publicar

En aprendizaje por refuerzo (RL) no hay una tabla de datos preparada: la IA genera los
suyos jugando. Por eso lo primero fue medir la velocidad del juego.

## Qué medimos

Sala de Balfrog, sin gráficos, 200.000 ticks, un solo proceso, en un MacBook Air M4:

- 77.097 ticks por segundo, unas 1.540 veces la velocidad normal (50 ticks por segundo).
- Es solo el juego: con Python y la red neuronal será más lento.

Un **tick** es un paso del juego: todo se mueve un poquito.

## Las cinco palabras básicas

| Palabra | Significado | En Cave Story |
|---|---|---|
| Agente | Quien decide | Nuestra red neuronal |
| Entorno | El mundo con el que interactúa | El motor del juego |
| Estado `s` | Lo que el agente sabe ahora | Posiciones, vidas, qué hace el jefe |
| Acción `a` | Lo que decide hacer | Moverse, saltar, disparar |
| Recompensa `r` | Un número que dice si fue bien | Dañar al jefe suma, recibir daño resta |

El ciclo se repite sin parar: estado → acción → recompensa y nuevo estado.

## La primera ecuación: el retorno

    G_t = r_t + γ·r_(t+1) + γ²·r_(t+2) + ...

- `G_t`: todo lo que el agente ganará desde el momento `t`. **Es lo que quiere maximizar.**
- `r_t`: la recompensa en ese momento.
- `γ` (gamma): entre 0 y 1; cuánto importa el futuro. Suele valer 0,99.

Ejemplo: ahora gana 1, luego 0 y después pierde 2, con γ = 0,99:

    G = 1 + 0,99·0 + 0,99²·(−2) = 1 + 0 − 1,9602 = −0,9602

Disparar dio un punto, pero dejó al agente mal colocado y el resultado total es negativo.
Por eso no basta con mirar la recompensa inmediata.
