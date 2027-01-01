[English](README.md) · [简体中文](README.zh-CN.md) · **Español** · [Português (Brasil)](README.pt-BR.md) · [日本語](README.ja.md) · [Türkçe](README.tr.md)

**planfold** convierte una conversación de planificación en archivos de proyecto que tu IA puede usar en todas las sesiones siguientes.

Probada en **Claude Code** y **Codex**. Debería funcionar también en [otras cinco herramientas](#dónde-funciona).

[Instalación](#instalación) · [Cómo se usa](#cómo-se-usa) · [Actualizar](#actualizar) · [Conviene saber](#conviene-saber)

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="images/es/hero-dark.png">
  <img alt="planfold: tres frases de una conversación de planificación, cada una unida al archivo del proyecto donde se guarda. Las decisiones van a historia.md y aspecto.md; la idea descartada va a la sección Evitar de jugabilidad.md." src="images/es/hero-light.png">
</picture>

Primero hablas de un proyecto grande con la IA. Cuando el plan está claro, ejecutas planfold en el mismo chat. La skill crea una carpeta de proyecto con lo que decidiste, lo que descartaste y por qué, lo que sigue abierto y cómo debe trabajar la IA en ese proyecto.

Está pensada para proyectos que llevan muchas sesiones, como un juego o una aplicación. Para algo pequeño no hace falta: pídelo directamente.

> Esta página está traducida con IA. Si ves un error o algo que suene raro, [abre un issue](https://github.com/draysaible/planfold/issues) o envía un pull request.

## Instalación

### Dónde funciona

| Herramienta | Estado |
| --- | --- |
| Claude Code (2.1.292 o posterior) | Probado |
| Codex | Probado. Tienes que marcar la carpeta del proyecto como de confianza |
| Cursor (Grok Build), GitHub Copilot, OpenCode, Antigravity, Kiro | Debería funcionar según su documentación, aún sin probar |

También necesitas [Git](https://git-scm.com). Un chat normal de ChatGPT o Claude en el navegador no basta, porque planfold crea archivos en tu ordenador. Si la usas en una herramienta sin probar, [cuéntame cómo te fue](https://github.com/draysaible/planfold/issues/new?template=tool-report.yml). Puedes escribir en español.

### Que la instale tu IA

Pega esto en tu herramienta de IA:

```text
Instálame la skill planfold desde https://github.com/draysaible/planfold

1. Descarga el repositorio en una carpeta temporal.
2. Lee skills/planfold/SKILL.md y dime en dos frases qué hace.
3. Pregúntame: "¿Quieres también el complemento de actualización? Cuando salga una
   versión nueva, actualiza planfold y, si quieres, tus proyectos con un solo comando."
4. Copia la carpeta skills/planfold completa en ~/.claude/skills/planfold si eres Claude
   Code, o en ~/.agents/skills/planfold si eres otra herramienta. Si dije que sí, copia
   también skills/planfold-update al lado. Si alguna carpeta ya existe, pregúntame
   antes de reemplazarla.
5. Comprueba que se copiaron todos los archivos y borra la carpeta temporal.

No cambies ningún otro archivo ni ajuste.
```

La herramienta puede pedir permisos durante la instalación. Instalar solo descarga este repositorio, copia las skills en tu carpeta de skills y borra la descarga temporal. Si pide permiso para otra cosa, pregúntale por qué antes de aceptar.

Después abre una sesión nueva y escribe `/planfold` (en Codex, `$planfold`). Si aparece en la lista, ya está.

**¿Prefieres la terminal?** Si tienes [Node.js](https://nodejs.org), ejecuta esto y elige en la lista qué instalar y en qué herramientas:

```sh
npx skills add draysaible/planfold -g
```

Este comando usa el instalador de código abierto [skills](https://github.com/vercel-labs/skills), que envía datos de uso anónimos. Si no quieres enviarlos, define antes `DISABLE_TELEMETRY=1`.

Para instalarla como plugin o a mano, consulta la [página en inglés](README.md#install).

## Cómo se usa

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="images/es/flow-dark.png">
  <img alt="Cuatro pasos: habla, escribe /planfold, trabaja y abre una sesión nueva. Los dos últimos se repiten durante todo el proyecto." src="images/es/flow-light.png">
</picture>

<sub>En Codex, escribe `$planfold` en lugar de `/planfold`.</sub>

### 1. Habla

Abre tu herramienta en cualquier carpeta y planifica el proyecto. La skill todavía no está en marcha. Puedes empezar así:

```text
Quiero hacer <tu proyecto>. Por ahora solo vamos a planificar, no crees archivos.
Hazme las preguntas de una en una. Dime si no estás de acuerdo o ves algo mejor.
```

### 2. Conviértelo en carpeta

Cuando el plan esté claro, escribe esto en el mismo chat. En Codex, escribe `$planfold`.

```text
/planfold
```

Te muestra la carpeta y los archivos que quiere crear. Cambia lo que quieras y dale el visto bueno. Un juego narrativo podría quedar así:

```text
Luz de Sal/
├── AGENTS.md       cómo trabaja la IA en este proyecto
├── CLAUDE.md       remite a Claude Code a AGENTS.md
├── plan.md         qué es, sus límites, sus fases
├── status.md       dónde lo dejaste, qué viene ahora
├── historia.md     ┐
├── jugabilidad.md  ├ archivos por tema, salen de tu plan
└── aspecto.md      ┘
```

Este es uno de esos archivos, sin retocar, de una prueba en Claude Code:

```markdown
# Jugabilidad

Qué hace el jugador cada noche, cómo se mueve y qué no debe tener el juego.

## Decisiones

- Cada noche el jugador mantiene encendida la lámpara y lee una carta.
- El farero camina, nunca corre.

## Evitar

- Sustos repentinos: romperían la calma.
- Un temporizador en pantalla: hace que la noche parezca una tarea.

## Preguntas abiertas

- ¿Puede el jugador salir del faro?
- ¿Cuántas noches dura el juego?
```

No hay una lista fija. Un juego de puzles tendrá `puzles.md`; una aplicación, quizá `pantallas.md`. Cuando se acumulan decisiones sobre un tema nuevo, el agente propone un archivo nuevo.

Si hablas en español, el contenido de los archivos también se escribe en español.

### 3. Trabaja

Abre tu herramienta **en la carpeta nueva** y escribe:

```text
Lee status.md y empecemos con la siguiente tarea.
```

El agente principal, el que habla contigo, reparte el trabajo entre subagentes y luego abre y revisa el resultado. Según la tarea, decide qué archivos lee cada uno, qué herramientas usa y cuánto se esfuerza. El aspecto y las sensaciones los juzgas tú. Las imágenes que apruebas se guardan en `examples/`, para que los siguientes subagentes vean qué es lo correcto.

### 4. Cambia de sesión

Tras dos o tres tareas, el agente anota las decisiones en los archivos, hace un commit en Git y te propone abrir una sesión nueva. También te da la primera frase que debes escribir en ella. Así el chat no crece sin parar.

### Qué hacen las reglas del proyecto

- El agente puede iniciar subagentes sin preguntarte y guarda el avance en commits de Git en tu ordenador. No lo sube a GitHub.
- Los archivos de trabajo grandes van a `raw/`, fuera de Git. **Haz tú la copia de seguridad de esa carpeta.**
- Puedes cambiar cualquier regla al planificar o más tarde en `AGENTS.md`.

Las reglas completas están [aquí](skills/planfold/assets/AGENTS.md) (en inglés).

## Actualizar

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="images/es/update-dark.png">
  <img alt="planfold se actualiza una vez. Los proyectos nuevos usan las reglas nuevas y los que ya tenías no cambian hasta que tú quieras." src="images/es/update-light.png">
</picture>

<sub>En Codex, escribe `$planfold-update` en lugar de `/planfold-update`.</sub>

Para esto hay un complemento opcional: `planfold-update`. Si no lo pediste al instalar, repite la instalación para añadirlo.

Abre el proyecto que quieras poner al día y escribe `/planfold-update` (en Codex, `$planfold-update`). Te pregunta dos cosas por separado:

1. **planfold en tu ordenador:** te cuenta qué ha cambiado y pregunta si lo actualiza. Solo afecta a los proyectos nuevos.
2. **El proyecto abierto:** te muestra las reglas nuevas. Puedes aceptarlas todas, algunas o ninguna. Basta con decir "acepta la 1, salta la 2 y en la 3 deja la mía".

No cambia sin preguntar las reglas que escribiste tú. No toca nunca tu plan, tus archivos por tema ni el proyecto en sí. Los cambios quedan en un solo commit de Git, así que puedes deshacerlos en un paso.

Si no aceptas ninguna, tus reglas siguen igual. Solo anota en la última línea de `AGENTS.md` lo que omitiste y hace un commit con eso, para no volver a preguntarlo.

Los cambios de cada versión están en [CHANGELOG.md](CHANGELOG.md) (en inglés).

## Subagentes más ligeros

Un subagente normal carga todo lo que tengas conectado antes de empezar a trabajar. planfold hace que el agente principal escriba agentes ligeros, solo con las herramientas necesarias. Esta es la diferencia que medí con Claude Code en uno de mis juegos:

| | Cargado antes de empezar |
| --- | --- |
| Subagente normal | 67.568 tokens |
| Agente ligero | 7.989 tokens |

Ese proyecto tenía 12 servidores MCP conectados; tus cifras serán distintas. En Codex se ahorra menos: en una prueba pequeña bajó de 24.236 a 18.362.

Los detalles de la medición están [aquí](docs/token-usage.md); cómo medirlo en tu proyecto y aligerar la sesión principal, [aquí](docs/claude-code.md) (en inglés).

## Conviene saber

- planfold está hecha para funcionar solo cuando la llamas.
- Aunque borres planfold, los proyectos que creaste siguen funcionando, porque sus reglas están en su propia carpeta.
- Esta página es un resumen. La versión más completa y actualizada es la [página en inglés](README.md).

## Licencia

[MIT](LICENSE)
