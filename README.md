<picture>
  <source media="(prefers-color-scheme: dark)" srcset="images/hero-dark.png">
  <img alt="planfold: three sentences from a planning chat, each connected to the project file it ends up in. Decisions go to story.md and look.md, a rejected idea goes under Avoid in gameplay.md." src="images/hero-light.png">
</picture>

**planfold** is a skill for Claude Code. You talk a big project through with Claude, then type `/planfold`. It turns that conversation into a project folder: what you decided, what you rejected and why, what is still open, and how Claude should work there.

Every later session starts from those files instead of a long chat. Each subagent reads only the one or two files its job needs.

It is made for projects that take many sessions, such as a game or an app. For a small job, just ask Claude directly.

## Install

Paste this into Claude Code:

```text
Install the planfold skill for me from https://github.com/draysaible/planfold

1. Download the repository to a temporary folder.
2. Read skills/planfold/SKILL.md and tell me in two sentences what it does.
3. Copy the skills/planfold folder to ~/.claude/skills/planfold. If that folder already
   exists, ask me before replacing it.
4. Check that SKILL.md and assets/AGENTS.md are in place, then delete the temporary folder.

Don't change any other file or setting.
```

Claude Code asks for your permission before it writes to your skills folder. Allow it.

Then start a new session and type `/planfold`. If it shows up in the list, you're ready.

<details>
<summary>Install it yourself instead</summary>

**macOS, Linux or Git Bash**

```sh
git clone https://github.com/draysaible/planfold.git
mkdir -p ~/.claude/skills
cp -r planfold/skills/planfold ~/.claude/skills/
```

**Windows PowerShell**

```powershell
git clone https://github.com/draysaible/planfold.git
New-Item -ItemType Directory -Force "$HOME\.claude\skills" | Out-Null
Copy-Item -Recurse planfold\skills\planfold "$HOME\.claude\skills\"
```

**As a plugin**

```text
/plugin marketplace add draysaible/planfold
/plugin install planfold@planfold
```

Installed as a plugin, the command is `/planfold:planfold`.

**Update:** run the install prompt again. **Remove:** delete `~/.claude/skills/planfold`. Projects you already made keep working, because their rules live in their own folder.

</details>

You need Claude Code 2.1.292 or later, and Git with your name and email set.

## How it works

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="images/flow-dark.png">
  <img alt="Four steps. 1 Talk: plan in any Claude chat. 2 /planfold: Claude shows the files and you approve. 3 Work: subagents build and the main agent checks. 4 Fresh session: Claude saves, commits and suggests a new session. Steps 3 and 4 repeat for the whole project." src="images/flow-light.png">
</picture>

### 1. Talk

Open Claude Code anywhere and plan the project. Nothing special is running yet. To get started:

```text
I want to make <your project>. Let's only plan for now, don't create any files.
Ask me one question at a time. Tell me when you disagree or see a better way.
```

### 2. Fold

When the plan feels solid, type this in the same chat:

```text
/planfold
```

Claude lists the folder and the files it wants to create. Change anything you like, then approve. A story game might get this:

```text
Saltlight/
├── AGENTS.md      how Claude works in this project
├── CLAUDE.md      points Claude to AGENTS.md
├── plan.md        what it is, its limits, its phases
├── status.md      where you left off, what comes next
├── story.md       ┐
├── gameplay.md    ├ topic files, chosen from your plan
└── look.md        ┘
```

There is no fixed list. A puzzle game gets `puzzles.md`, an app might get `screens.md`. When a new topic piles up decisions, Claude suggests a new file.

### 3. Work

Open Claude Code **in the new folder** and type:

```text
Read status.md and let's start with the next job.
```

Claude hands production work to subagents and checks the result. You judge how it looks and feels. Approved looks are saved as screenshots in `examples/`, so later subagents can see what right looks like.

### 4. Change sessions

Long sessions get slow, expensive and forgetful. After two or three jobs Claude saves the decisions, commits to Git and hands you the first line for a new session. Open one and paste it.

## Who reads what

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="images/pick-dark.png">
  <img alt="A grid of three jobs. Building the lamp room uses look.md, an example image and the builder agent. Researching foghorns uses sound.md and the researcher agent. Writing a letter uses story.md and a newly written writer agent. Effort is medium, low and high." src="images/pick-light.png">
</picture>

A subagent can't see your chat. For every job the main agent picks the files to read and an agent with the right tools. Agents are small files in `.claude/agents/`. There is one per *type* of job, and the main agent writes a new one only when none fits. Claude Code may ask for your permission before it writes there.

It also decides how hard each subagent works, with Claude Code's `effort` setting:

| Effort | Used for |
| --- | --- |
| `low` | Work with known steps: renaming, repeating an approved example, finding one fact |
| `medium` | Ordinary production with clear limits |
| `high` | Connected parts, a bug with an unknown cause, work that needs design decisions |

Each agent file has a usual level, and a single job can get a different one. `xhigh` and `max` are used only if you ask. The idea of matching power to the job comes from [Superpowers](https://github.com/obra/superpowers), which does it by choosing the model. planfold keeps your model and changes the effort.

## OpenAI and Anthropic describe the same ideas

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="images/sources-dark.png">
  <img alt="Three planfold habits, each connected to a published source. Short rules with separate topic files: OpenAI, February 2026. A fresh subagent for each job: Anthropic, September 2025. New sessions that pick up the work: Anthropic, November 2025." src="images/sources-light.png">
</picture>

Check it yourself:

| In planfold | Source | Section to read |
| --- | --- | --- |
| A short `AGENTS.md`, details in topic files | OpenAI, [Harness engineering](https://openai.com/index/harness-engineering) | We made repository knowledge the system of record |
| A fresh subagent that reports back briefly | Anthropic, [Effective context engineering for AI agents](https://www.anthropic.com/engineering/effective-context-engineering-for-ai-agents) | Sub-agent architectures |
| `status.md`, Git and a new session | Anthropic, [Effective harnesses for long-running agents](https://www.anthropic.com/engineering/effective-harnesses-for-long-running-agents) | Getting up to speed |

These posts support the separate ideas. Neither company made, tested or endorsed planfold, and the way it combines them is its own.

## Keep subagents cheap to start

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="images/cost-dark.png">
  <img alt="Tokens loaded before work starts. general-purpose: 67,568. With its own tool list: 12,167. With omitClaudeMd as well: 7,989." src="images/cost-light.png">
</picture>

Measured in one of my own game projects, in the desktop app with 12 MCP servers connected. Your numbers will differ. The 67,568 tokens were roughly:

| What was loaded | Tokens | How to avoid it |
| --- | ---: | --- |
| Built-in and app tools | 34,000 | Give the agent a short `tools:` list |
| List of installed skills | 10,000 | Same short `tools:` list |
| The assignment and your `CLAUDE.md` rules | 9,000 | `omitClaudeMd: true`, with the rules it needs in the agent file |
| MCP servers | 9,000 | Same short `tools:` list |
| Everything else | 6,000 | |

planfold tells Claude to write its agents this way, so there is nothing for you to set up.

## See the difference yourself

Optional. Once subagents have done a job or two in your planfold project, paste this there to see how many tokens each one loaded before it started:

```text
Find the transcripts of this project's latest subagents, under
~/.claude/projects/<project>/<session>/subagents/.
For each one, take the first assistant message and add input_tokens, cache_read_input_tokens
and cache_creation_input_tokens.
Show me a table with agent type, job and startup tokens. Don't change any file.
```

Compare the result with the chart above, or run the same prompt in a project you made without planfold.

## Give small jobs together

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="images/batch-dark.png">
  <img alt="Example: a door, a window and a skirting board asked for in three messages cost 36 thousand tokens, in one message 20 thousand, because startup is paid once." src="images/batch-light.png">
</picture>

Every new subagent pays the startup cost again. This one is in your hands:

| You have | Do this |
| --- | --- |
| A few small, similar jobs | Ask for them in one message: "Model the door, the window and the skirting board." |
| A small fix right after a job | Say so straight away and ask for the same subagent: "Have the same subagent lower the door handle." |
| A big or different job | Let a new subagent start. A long-running one rereads its whole history at every step, which soon costs more than a fresh start. |

## Optional: make your main session lighter too

Your subagents are already lean. Your main session still loads every skill and MCP server you have installed, including ones this project never uses. To clean that up, paste this in your project folder:

```text
Help me cut down what Claude Code loads in this project. Change nothing until I approve.

1. List the MCP servers and skills available in this session, and where each one comes from.
2. Read AGENTS.md, plan.md and the topic files. Mark each server and skill as needed,
   sometimes or not needed here, with a short reason.
3. Show me the list and wait for my answer.

After I approve:
- Skills: add them to "skillOverrides" in this project's .claude/settings.local.json. Use
  "user-invocable-only" for sometimes and "off" for not needed. Keep every setting that is
  already there.
- Plugin skills ignore that setting. Tell me which plugins to turn off in /plugin.
- MCP servers: don't edit or remove my configuration. Give me the names to switch off in
  /mcp, which only affects this project.
- Make sure .claude/settings.local.json is in .gitignore.
```

## Good to know

- planfold runs only when you type it. Claude can't start it by itself.
- It never overwrites an existing file and never pushes to GitHub.
- It writes the files in the language you are speaking.
- Large working files go into `raw/`, which stays out of Git. Back that folder up yourself.
- Everything it sets up is plain text. To change how a project works, edit its `AGENTS.md`.

## License

[MIT](LICENSE)
