# Manual de buenas prácticas para trabajos universitarios en grupo

**Autores:** Paolo Mauceri y Brayan Teran

**Actividad 4** · Versión 1.1 · Diciembre de 2026

**Repositorio:** https://github.com/paolomauceri/diplomado-actividad-4.1

## Introducción

Casi todos hemos pasado por lo mismo: el profesor manda un trabajo en grupo, se arma un chat, alguien dice "yo hago la introducción" y no se vuelve a saber nada hasta la noche antes de la entrega. Ahí aparecen cuatro documentos distintos, cada uno con su tipo de letra, y a alguien le toca quedarse hasta las tres de la mañana pegando todo.

Este manual no pretende ser un tratado sobre trabajo en equipo. Es una lista ordenada de las cosas que, cuando las hacemos, el trabajo sale mejor y con menos estrés. Varias las aprendimos después de que algo saliera mal, así que en algunos puntos contamos qué fue lo que pasó.

Está pensado para grupos de dos a cinco personas y para trabajos escritos normales (informes, monografías, proyectos de materia), con o sin exposición al final.

## Cómo está organizado

Cada sección se puede leer por separado. Si el grupo ya está formado y solo tienen dudas con las citas, pueden ir directo a esa parte.

1. Organización del equipo y roles
2. Gestión del tiempo
3. Herramientas colaborativas
4. Formato y redacción
5. Citación y referencias
6. Presentación y defensa
7. Anexo A: Lista de verificación antes de entregar
8. Anexo B: Plantilla de acta de reunión

## Cómo se hizo este manual

El manual se escribió usando lo mismo que recomienda. Cada sección empezó como una tarea en un tablero, se escribió en una rama aparte y pasó por la revisión del otro integrante antes de entrar al documento principal. Todo el historial (issues, ramas, pull requests y versiones) se puede ver en el repositorio:

https://github.com/paolomauceri/diplomado-actividad-4.1

![Flujo de trabajo que seguimos para cada sección](../imagenes/flujo-de-trabajo.svg)

## Lo que nos pasó en el camino

No todo salió a la primera, y nos parece más útil contarlo que esconderlo.

- Empezamos mal desde el primer comando. El repositorio se inicializó en la carpeta equivocada, una más arriba de donde tocaba, y casi se suben archivos que no eran del manual. Hubo que borrarlo y volver a crearlo en la carpeta correcta.
- En la computadora de Brayan no se podía instalar Git al principio, así que su parte arrancó más tarde que la de Paolo.
- La primera rama de Brayan llegó a GitHub vacía. Los archivos estaban pegados en la raíz del repositorio y no en `documentos/`, y además faltó el `git add`. GitHub decía que no había nada que comparar y tardamos un rato en entender por qué.
- El conflicto que queríamos practicar no apareció en el primer intento. Cada anexo estaba en un archivo distinto, así que Git los fusionó sin quejarse. Solo salió cuando los dos agregamos una línea en el mismo lugar del índice de esta introducción. Lo resolvimos dejando las dos líneas y corrigiendo la numeración.

De todo eso nos quedó una costumbre: correr `git status` antes de cada commit y leer lo que dice. Casi todos los errores de arriba se habrían visto ahí.
