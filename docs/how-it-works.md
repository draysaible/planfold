[← Back to planfold](../README.md)

# Who reads what

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../images/pick-dark.png">
  <img alt="A grid of three jobs. Building the lamp room uses look.md, an example image and the builder agent. Researching foghorns uses sound.md and the researcher agent. Writing a letter uses story.md and a newly written writer agent. Effort is medium, low and high." src="../images/pick-light.png">
</picture>

<sub>Example with Claude Code agent files. Codex uses `.toml` files.</sub>

A subagent can't see your chat. For every job the main agent picks the files to read and an agent with the right tools.

Agents are small files in your tool's own agent folder, such as `.claude/agents/` or `.codex/agents/`. There is one per *type* of job, and the main agent writes a new one only when none fits. Your tool may ask for permission before it writes there.

Where the tool has an effort setting, the main agent also chooses how much thinking each job gets. There is no fixed table: two jobs of the same type can get different levels. It keeps your model and changes only the effort.

## What differs between tools

| Tool | What to know |
| --- | --- |
| Claude Code | Each agent gets its own list of tools |
| Codex | Agents keep your connections and permissions. Apps and plugins can be turned off |
| Cursor | Subagents get every tool |
| Antigravity, Kiro | No effort setting for subagents |
| Tools without subagents | The main agent does the work itself, one job at a time |

Everything planfold sets up is plain text. To change how a project works, edit its `AGENTS.md`.

## When it runs

planfold is made to run only when you call it. Claude Code, Codex, Cursor, Copilot and OpenCode have a setting for this. Elsewhere the skill itself tells the AI to stop if you didn't ask for it. It never overwrites an existing file.
