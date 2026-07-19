# Cajita Musical — FPGA

FPGA-Cajita-Musical es un proyecto público desarrollado en una FPGA, con el objetivo de producir la canción 'Feliz Cumpleaños', generando las notas de la misma, para la asignatura 'Electrónica Digital' (2024)

## Introducción Proyecto FPGA

Sistema digital de tiempo real implementado en una FPGA que reproduce la melodía de *"Feliz Cumpleaños"*. Utiliza un buzzer como salida de audio y LEDs para visualizar la secuencia de notas, con generador de notas y melodía.
Implementacion en Lenguaje Verilog(.v), con Testbench (.tb) para pruebas y salidas simuladas

## ¿Qué hace?

- Genera las 25 notas musicales de la melodía *"Feliz Cumpleaños"*.
- Emite el sonido a través de un buzzer pasivo conectado a la FPGA.
- Muestra en 3 LEDs el código binario de la nota que se está reproduciendo (8 notas posibles).
- Permite ajustar la duración de cada nota mediante un parámetro configurable en el código.
- Incluye un LED indicador que parpadea durante la duración de cada nota.

## ¿Cómo funciona?

El sistema se compone de tres módulos principales diseñados en Verilog, más un módulo top que los integra:

1. **Secuenciador de notas** — Un contador que recorre los 25 estados de la melodía. Cada estado tiene asociado un código de 3 bits (0 a 7) que selecciona la nota correspondiente mediante un codificador combinacional. Este código alimenta al generador de frecuencia y a los LEDs de visualización.

2. **Generador de frecuencia** — Un contador con comparador que, a partir del reloj de 12 MHz de la FPGA, genera una señal cuadrada con la frecuencia deseada. El valor de comparación (divisor) se calcula como:
   
   - `divisor = (frecuencia_reloj / (2 * frecuencia_nota))`
   - Se aplica una corrección empírica (ajuste manual) para compensar las características del buzzer, ya que la frecuencia real medida con la aplicación *Physics Toolbox Suite* difería de la teórica.

3. **Contador de duración** — Módulo que cuenta el tiempo durante el cual cada nota debe sonar. La duración se define por un parámetro `DURACION` (por defecto 0,5 segundos) y se implementa con un contador de ciclos de reloj. Cuando alcanza el valor máximo, se genera una señal de *fin de nota* que hace avanzar al secuenciador.

El módulo **top** (`top_cajita.v`) instancia estos tres bloques y conecta las señales de reloj, reset, salida del buzzer y LEDs. La salida de audio se obtiene a través de un flip‑flop tipo T que convierte la señal de habilitación en una onda cuadrada audible.

## Tecnologías

| Componente      | Detalle                                                                             |
| --------------- | ----------------------------------------------------------------------------------- |
| Lenguaje        | Verilog HDL                                                                         |
| Plataforma      | FPGA (sintetizado con herramientas open-source Apio / IceStorm)                     |
| Diseño lógico   | Contadores, comparadores, codificadores, flip‑flops tipo T                          |
| Visualización   | 3 LEDs para código de nota (binario), 1 LED para indicador de duración              |
| Salida de audio | Buzzer pasivo (zumbador)                                                            |
| Verificación    | GTKWave (simulación funcional), Physics Toolbox Suite (medición de frecuencia real) |





## Datos de las notas (melodía "Feliz Cumpleaños")

| Nota musical | Símbolo | Frecuencia (Hz) | Divisor teórico (12 MHz) | Divisor corregido (empírico) | Código (3 bits) |
| ------------ | ------- | --------------- | ------------------------ | ---------------------------- | --------------- |
| +Do (agudo)  | +C      | 523.25          | 11466                    | 11466                        | 0               |
| Do           | C       | 261.63          | 22933                    | 22933                        | 1               |
| Re           | D       | 293.66          | 20431                    | 20431                        | 2               |
| Mi           | E       | 329.63          | 18202                    | 18202                        | 3               |
| Fa           | F       | 349.23          | 17180                    | 17180                        | 4               |
| Sol          | G       | 392.00          | 15306                    | 15306                        | 5               |
| La           | A       | 440.00          | 13636                    | 13636                        | 6               |
| Si           | B       | 493.88          | 12148                    | 12148                        | 7               |

*Nota:* Los divisores corregidos se obtuvieron midiendo la frecuencia real del buzzer con un smartphone y ajustando el divisor hasta que coincidiera con la nota deseada. La corrección fue necesaria debido a la respuesta no lineal del buzzer y a las tolerancias del oscilador de la FPGA.

## Parámetros configurables

- **Duración de cada nota**: se modifica la constante `DURACION` (en milisegundos) dentro del módulo `contador_duracion.v`. Por defecto está en 500 ms.
- **Secuencia de la melodía**: se puede reemplazar el arreglo de códigos de nota en `secuenciador.v` para tocar otra canción.
- **Frecuencias**: se ajustan cambiando los divisores en el codificador del generador de frecuencia.

## Simulación y pruebas

- **Simulación funcional**: se utilizó GTKWave para verificar el comportamiento de cada módulo por separado. Se probaron casos borde como el cambio de nota, el reinicio y la duración exacta.
- **Prueba en FPGA**: se cargó el diseño en la FPGA y se conectó un buzzer a la salida. Se midió la frecuencia real con la app *Physics Toolbox Suite* para ajustar los divisores empíricamente.
- **Limitación observada**: para tiempos de simulación largos (del orden de segundos), GTKWave presentó errores debido a la necesidad de contar millones de ciclos de reloj. Por eso la verificación final se realizó directamente en el hardware.

## ¿Cómo usar?

1. Sintetizar el diseño con Apio/IceStorm:
   
   ```bash
   apio build
   ```

2. Cargar en la FPGA:
   apio upload

3. Conectar un buzzer pasivo entre el pin de salida (definido en el top) y GND.

4. Alimentar la FPGA; la melodía comenzará automáticamente.

5. Observar los LEDs que muestran el código binario de la nota actual.

## Autores

Francisco Maldonado · Cristhian Bazán Menis

Ingeniería en Informática - FICH, UNL

Electrónica Digital (2024)
