[← Back to planfold](../README.md)

# Who reads what

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../images/pick-dark.png">
  <img alt="A grid of three jobs. Building the lamp room uses look.md, an example image, the builder agent and the check models.md. Researching foghorns uses sound.md, the researcher agent and the check sources.md. Writing a letter uses story.md, a newly written writer agent and the check letters.md. In this example effort is medium, low and high." src="../images/pick-light.png">
</picture>

<sub>Example with Claude Code agent files. Codex uses `.toml` files.</sub>

A subagent can't see your chat. For every job the main agent picks the files to read and an agent with the right tools.

Agents are small files in your tool's own agent folder, such as `.claude/agents/` or `.codex/agents/`. There is one per *type* of job, and the main agent writes a new one only when none fits. Your tool may ask for permission before it writes there.

Where the tool has an effort setting, the main agent also chooses how much thinking each job gets. There is no fixed table: two jobs of the same type can get different levels. It keeps your model and changes only the effort.

## What gets checked

As a project grows, so does the list of things that could break. Running all of it after every small job costs time and tokens, so checks are picked per job too.

They live in `checks/`, one short file per topic. A file says when to use it, what to look at and how. That can be an automated test, a script, a measurement or opening the result and looking, so it works for a game, a website, a video or a book. For example:

```markdown
Use when furniture is added or moved.

- Does it stand on the floor, inside a room, clear of other furniture?
  Run: <the command for the furniture tests only>
- Can you tell what it is from across the room? Take one screenshot and look.
```

There is no ready-made list. The main agent writes a file when a check will be needed again, and gives a subagent only the ones its job could break. All of them run once when a large part is finished or something shared changes.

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
