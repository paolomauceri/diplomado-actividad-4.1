# Manual de buenas prácticas para trabajos universitarios en grupo

Este repositorio contiene un manual corto con las prácticas que nos han funcionado (y algunas que aprendimos por las malas) al hacer trabajos en grupo en la universidad: cómo organizarse, cómo repartir el tiempo, qué herramientas usar, cómo dar formato, cómo citar y cómo presentar.

Es el proyecto de la Actividad 4 del diplomado. La idea de la actividad no es programar, sino usar Git y GitHub para escribir un documento entre varios, con ramas, pull requests, revisiones y versiones.

## Integrantes

| Integrante | Secciones a cargo |
|---|---|
| Paolo Mauceri | Organización y roles, Gestión del tiempo, Formato y redacción |
| Brayan Teran | Herramientas colaborativas, Citación y referencias, Presentación y defensa |

## Estructura del repositorio

```
documentos/    Las secciones del manual, un archivo Markdown por sección
imagenes/      Figuras que se usan dentro del manual
referencias/   Lista de fuentes consultadas, en formato APA 7
scripts/       Script para generar el PDF a partir de los Markdown
CHANGELOG.md   Cambios de cada versión
```

Los archivos de `documentos/` están numerados para que se lean (y se junten en el PDF) en orden.

## Cómo leer el manual

Hay dos formas:

1. Directamente en GitHub, entrando a la carpeta `documentos/` y empezando por `00-introduccion.md`.
2. Descargando el PDF de la última versión desde la pestaña **Releases** del repositorio.

## Cómo generar el PDF

El PDF se arma juntando todos los Markdown de `documentos/`. Se necesita Windows con Microsoft Edge y Node.js instalados (no hace falta instalar nada más, el script usa `npx`).

Desde la raíz del repositorio, en PowerShell:

```powershell
powershell -ExecutionPolicy Bypass -File scripts\generar-pdf.ps1
```

El resultado queda en `manual-buenas-practicas.pdf`, en la raíz.

## Cómo contribuir

Nadie escribe directo en `main`. Todo cambio pasa por este flujo:

![Flujo de trabajo del repositorio](imagenes/flujo-de-trabajo.svg)

1. **Issue.** Antes de escribir, tiene que existir un issue que describa la sección o la corrección. Asígnatelo y muévelo a "En progreso" en el tablero.
2. **Rama.** Crea una rama desde `main` actualizado:
   ```bash
   git checkout main
   git pull
   git checkout -b seccion/nombre-de-la-seccion
   ```
3. **Commits.** Haz commits pequeños y con mensajes que digan qué cambió, por ejemplo `Agrega ejemplos de citas parentéticas`. Evita mensajes como `cambios` o `listo`.
4. **Pull request.** Sube la rama (`git push -u origin nombre-de-la-rama`) y abre un PR hacia `main`. En la descripción escribe `Closes #N` con el número del issue para que se cierre solo al fusionar.
5. **Revisión.** El otro integrante lee el PR y deja comentarios. No se fusiona un PR sin al menos una revisión. Si piden cambios, se corrigen en la misma rama.
6. **Merge.** Cuando el PR está aprobado se fusiona y se borra la rama.

### Nombres de ramas

- `seccion/...` para secciones nuevas del manual.
- `mejora/...` para ampliar o reorganizar algo que ya existe.
- `correccion/...` para errores de ortografía, enlaces rotos y cosas así.

### Si aparece un conflicto

Pasa cuando dos personas tocan las mismas líneas. No hay que asustarse:

```bash
git checkout mi-rama
git pull origin main
```

Git marca el archivo con `<<<<<<<`, `=======` y `>>>>>>>`. Se abre el archivo, se deja el texto como debe quedar (normalmente combinando lo de los dos), se borran las marcas y se hace commit. Después `git push` y el PR se actualiza solo.

## Versiones

Cada versión del manual se marca con un tag (`v1.0`, `v1.1`, ...) y lo que cambió se anota en [CHANGELOG.md](CHANGELOG.md). Subimos el segundo número cuando se agrega o mejora contenido.
