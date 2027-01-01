# Agent files by tool

How each coding tool stores its subagent types. Copy only the entry for the tool you are running in into the project's `AGENTS.md`. If your tool isn't here, check its documentation or ask the user; don't guess.

## Claude Code

`.claude/agents/<name>.md`. Frontmatter: `name`, `description`, `tools` (the specific tools it needs, not a whole connection), `model: inherit`, `omitClaudeMd: true`. Instructions go in the body. Because of `omitClaudeMd` it doesn't see this file or the user's global instructions. Pass `effort` when you start it. Start `general-purpose` only when no lean type can do the job; it is far heavier to start.

## Codex

`.codex/agents/<name>.toml`. Fields: `name`, `description`, `developer_instructions`. There is no tool list; it inherits the parent's connections and permissions. To keep it light, set `skills.include_instructions = false`, and turn off `features.apps` and `features.plugins` unless the job needs them. Codex reads this folder only when the project is trusted; if you can't choose the agent type, ask the user to trust the project folder and open a new session. Start it without this conversation (`fork_turns: none`) and pass the reasoning effort. Don't write `model_reasoning_effort` in the file; it would override what you pass.

## Cursor (Grok Build)

`.cursor/agents/<name>.md`. Frontmatter: `name`, `description`, `model`, `readonly: true` for jobs that only read. Instructions go in the body. There is no tool list; it inherits every tool. Effort is part of the model setting in the file, such as `model: <model id>[effort=high]`; use `model: inherit` otherwise.

## GitHub Copilot

`.github/agents/<name>.agent.md`. Frontmatter: `name`, `description`, `tools` (such as `read`, `search`, `edit`, `execute`, `web`). Leave `model` out to keep the current one. Instructions go in the body. Effort is set in the file as `reasoning-effort`.

## OpenCode

`.opencode/agents/<name>.md`. Frontmatter: `description`, `mode: subagent`, and `permissions`, an ordered list of `action`, `resource` and `effect` where the last match wins: deny everything first, then allow what the job needs. Instructions go in the body. Leave `model` out to keep the current one. Effort is a variant at the end of the model name in the file, such as `provider/model#high`.

## Antigravity

`.agents/agents/<name>.md`. Frontmatter: `name`, `description`, `tools` (exact names, such as `read_file`, `edit_file`, `write_file`, `run_command`, `send_message`; a misspelled name can hang the subagent), `mainAgent: false`, `model: inherit`. Instructions go in the body. There is no effort setting; leave it.

## Kiro

`.kiro/agents/<name>.md`. Frontmatter: `name`, `description`, `tools` (such as `read`, `write`, `shell`, `web`). Leave `model` out to keep the current one. Instructions go in the body. There is no effort setting in the file; leave it.
