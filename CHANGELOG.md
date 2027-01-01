# Changelog

What changed in each version. "Project rules" are the ones copied into your project's `AGENTS.md`; projects you already made keep their old ones until you run `/planfold-update` (`$planfold-update` in Codex) in them.

## 1.3.2

- `planfold-update` asks for permission when the skills folder is write-protected, as in Codex. It always says what changed before it asks, and keeps its temporary download outside your project.
- **Project rules:** no change.

## 1.3.1

- `planfold-update` asks for permission when the tool's sandbox blocks the download, and asks nothing when a project has no rule to update.
- **Project rules:** no change.

## 1.3.0

- New optional add-on: `planfold-update`. It updates planfold and, if you want, the rules of a project you already made.
- **Project rules:** the file now ends with a line that says which version it came from. Nothing else changed.

## 1.2.0

- Works in Codex too. Prepared for Cursor, GitHub Copilot, OpenCode, Antigravity and Kiro from their documentation.
- planfold asks which name and email to use if Git has none set.
- **Project rules:** they no longer assume Claude Code. Agent files go in the folder of the tool you use. Subagents are told which sections aren't for them. If the tool has no subagents, the main agent does the work itself.

## 1.1.1

- **Project rules:** the main agent decides the effort of each job by itself. The table that matched job types to effort levels is gone.

## 1.1.0

- **Project rules:** the main agent chooses an effort level every time it starts a subagent.

## 1.0.0

- First version.
