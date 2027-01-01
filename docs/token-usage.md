[← Back to planfold](../README.md)

# Token usage

## What a subagent loads before it starts

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../images/cost-dark.png">
  <img alt="Tokens loaded before work starts. Default subagent: 67,568. With only the tools it needs: 12,167. With only the rules it needs as well: 7,989." src="../images/cost-light.png">
</picture>

Measured in Claude Code, in one of my own game projects, in the desktop app with 12 MCP servers connected. Your numbers will differ. The 67,568 tokens were roughly:

| What was loaded | Tokens | How to avoid it |
| --- | ---: | --- |
| Built-in and app tools | 34,000 | Give the agent a short `tools:` list |
| List of installed skills | 10,000 | Same short `tools:` list |
| The assignment and your `CLAUDE.md` rules | 9,000 | `omitClaudeMd: true`, with the rules it needs in the agent file |
| MCP servers | 9,000 | Same short `tools:` list |
| Everything else | 6,000 | |

planfold tells the main agent to write its agents this way, so there is nothing for you to set up.

## Two example projects

How light an agent can get depends on your tool. planfold writes the right settings for the one you use.

| | Claude Code | Codex |
| --- | --- | --- |
| Normal subagent | 67,568 tokens | 24,236 tokens |
| Lean agent | 7,989 tokens | 18,362 tokens |
| Saved | 88% | 24% |
| Choose its tools one by one | Yes | No, only turn off apps and plugins |
| Leave out the list of skills | Yes | Yes |
| Leave out the project rules file | Yes | No setting found |

These are two different projects with different setups, so each column describes only itself. The Codex numbers come from one small test. The other tools weren't measured.

## Give small jobs together

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../images/batch-dark.png">
  <img alt="Example: a door, a window and a skirting board asked for in three messages cost 36 thousand tokens, in one message 20 thousand, because startup is paid once." src="../images/batch-light.png">
</picture>

Every new subagent pays the startup cost again. This one is in your hands:

| You have | Do this |
| --- | --- |
| A few small, similar jobs | Ask for them in one message: "Model the door, the window and the skirting board." |
| A small fix right after a job | Say so straight away and ask for the same subagent: "Have the same subagent lower the door handle." |
| A big or different job | Let a new subagent start. A long-running one rereads its whole history at every step, which soon costs more than a fresh start. |
