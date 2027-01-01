**English** · [Türkçe](README.tr.md)

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="images/hero-dark.png">
  <img alt="planfold: three sentences from a planning chat, each connected to the project file it ends up in. Decisions go to story.md and look.md, a rejected idea goes under Avoid in gameplay.md." src="images/hero-light.png">
</picture>

**planfold** is a skill for AI coding tools such as Claude Code, Codex and Cursor. You talk a big project through with your AI, then type `/planfold`. It turns that conversation into a project folder: what you decided, what you rejected and why, what is still open, and how the AI should work there.

Every later session starts from those files instead of a long chat. Each subagent reads only the one or two files its job needs.

It is made for projects that take many sessions, such as a game or an app. For a small job, just ask for it directly.

## Install

Paste this into your AI coding tool:

```text
Install the planfold skill for me from https://github.com/draysaible/planfold

1. Download the repository to a temporary folder.
2. Read skills/planfold/SKILL.md and tell me in two sentences what it does.
3. Ask me: "Do you want the update add-on too? When a new version comes out, it updates
   planfold and, if you want, your existing projects with one command."
4. Copy the whole skills/planfold folder to ~/.claude/skills/planfold if you are Claude
   Code, or to ~/.agents/skills/planfold if you are another tool. If I said yes, copy
   skills/planfold-update next to it. If a folder already exists, ask me before
   replacing it.
5. Check that every file was copied, then delete the temporary folder.

Don't change any other file or setting.
```

**Prefer the terminal?** With [Node.js](https://nodejs.org) installed, run this. It lets you pick `planfold`, the optional `planfold-update`, and your tools:

```sh
npx skills add draysaible/planfold -g
```

This uses the open source [skills](https://github.com/vercel-labs/skills) installer, which sends anonymous usage data. Set `DISABLE_TELEMETRY=1` to turn that off.

Your tool may ask for permission before it writes to the skills folder. Allow it.

Then start a new session and type `/planfold`, or `$planfold` in Codex. If it shows up in the list, you're ready.

### The add-on: planfold-update

Optional, but recommended. planfold works fully without it. It adds one command, `/planfold-update`, for when a new version comes out. [See how updating works](#when-a-new-version-comes-out). You can add it later too: run the same install again.

### Where it works

| Tool | Status | Good to know |
| --- | --- | --- |
| Claude Code | Tested | Needs 2.1.292 or later |
| Codex | Tested | Trust the project folder, or Codex ignores its agent files |
| Cursor (Grok Build) | Should work, not tested | Subagents get every tool |
| GitHub Copilot | Should work, not tested | |
| OpenCode | Should work, not tested | |
| Antigravity | Should work, not tested | No effort setting for subagents |
| Kiro | Should work, not tested | No effort setting for subagents |

"Should work" means the tool's own documentation says it reads this skill format. If you try one, [tell me how it went](https://github.com/draysaible/planfold/issues).

It needs a tool that can create files on your computer, so a normal ChatGPT or Claude chat in the browser isn't enough. You also need Git with your name and email set.

<details>
<summary>Other ways to install, update and remove</summary>

**By hand, on macOS, Linux or Git Bash**

```sh
git clone https://github.com/draysaible/planfold.git
mkdir -p ~/.agents/skills
cp -r planfold/skills/planfold ~/.agents/skills/
cp -r planfold/skills/planfold-update ~/.agents/skills/   # optional add-on
```

**By hand, in Windows PowerShell**

```powershell
git clone https://github.com/draysaible/planfold.git
New-Item -ItemType Directory -Force "$HOME\.agents\skills" | Out-Null
Copy-Item -Recurse planfold\skills\planfold "$HOME\.agents\skills\"
# optional add-on:
Copy-Item -Recurse planfold\skills\planfold-update "$HOME\.agents\skills\"
```

For Claude Code, use `.claude` instead of `.agents` in both.

**As a Claude Code plugin**

```text
/plugin marketplace add draysaible/planfold
/plugin install planfold@planfold
```

For the optional add-on, also run:

```text
/plugin install planfold-update@planfold
```

Installed as plugins, the commands are `/planfold:planfold` and `/planfold-update:planfold-update`.

**Update without the add-on:** install it again. This updates planfold for new projects only. **Remove:** delete the `planfold` and `planfold-update` folders from your skills folder. Projects you already made keep working, because their rules live in their own folder.

</details>

## How it works

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="images/flow-dark.png">
  <img alt="Four steps. 1 Talk: plan in a normal chat. 2 /planfold: it shows the files and you approve. 3 Work: subagents build and the main agent checks. 4 Fresh session: the agent saves, commits and suggests a new session. Steps 3 and 4 repeat for the whole project." src="images/flow-light.png">
</picture>

### 1. Talk

Open your tool anywhere and plan the project. Nothing special is running yet. To get started:

```text
I want to make <your project>. Let's only plan for now, don't create any files.
Ask me one question at a time. Tell me when you disagree or see a better way.
```

### 2. Fold

When the plan feels solid, type this in the same chat (`$planfold` in Codex):

```text
/planfold
```

It lists the folder and the files it wants to create. Change anything you like, then approve. A story game might get this:

```text
Saltlight/
├── AGENTS.md      how the AI works in this project
├── CLAUDE.md      points Claude Code to AGENTS.md
├── plan.md        what it is, its limits, its phases
├── status.md      where you left off, what comes next
├── story.md       ┐
├── gameplay.md    ├ topic files, chosen from your plan
└── look.md        ┘
```

There is no fixed list. A puzzle game gets `puzzles.md`, an app might get `screens.md`. When a new topic piles up decisions, the agent suggests a new file.

### 3. Work

Open your tool **in the new folder** and type:

```text
Read status.md and let's start with the next job.
```

The main agent hands production work to subagents and checks the result. You judge how it looks and feels. Approved looks are saved as screenshots in `examples/`, so later subagents can see what right looks like.

### 4. Change sessions

Long sessions get slow, expensive and forgetful. After two or three jobs the agent saves the decisions, commits to Git and hands you the first line for a new session. Open one and paste it.

## When a new version comes out

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="images/update-dark.png">
  <img alt="You update planfold on your computer once, for example from 1.3.0 to 1.4.0. New projects start with the new rules. Projects you already made keep their own rules until you open one and run /planfold-update, where you pick the changes." src="images/update-light.png">
</picture>

Each project has its own copy of the rules, so an update can't change it behind your back. With the [planfold-update add-on](#the-add-on-planfold-update), one command takes care of both.

**1. Open the project you want to bring up to date** and type this (`$planfold-update` in Codex):

```text
/planfold-update
```

**2. It asks about planfold on your computer first.** The version numbers and changes here are made up:

```text
planfold on this computer: 1.3.0. New version: 1.4.0.
This affects only the projects you make from now on. Update it?
```

**3. Then it asks about the open project.** You can take all, some or none:

```text
Saltlight still uses the 1.3.0 rules, and works fine with them. You could take:

1. New: show a two-line plan before changing more than five files.
2. Changed: ask before adding files over 20 MB to Git. It was 50 MB.
3. You changed this one yourself: suggest a new session after every job.
   planfold now says after three or four jobs. Which one do you want to keep?
```

**4. Answer in your own words,** such as `Take 1, skip 2, keep mine for 3`. Then open a new session so the new rules load.

| In your project | What happens |
| --- | --- |
| Rules you picked | Updated in `AGENTS.md` and saved as one Git commit, so you can undo it in one step |
| Rules you turned down | Stay as they are. You aren't asked about them again unless they change |
| Rules you wrote or changed yourself | Stay as they are, unless you choose the new version |
| Your plan, status, topic files, examples and the work itself | Never touched |
| Agent files | Changed only if a rule you picked affects them, and only after asking |

**Good to know**

- **Several old projects?** Run it in each one you still work on. A finished project can stay as it is.
- **Not inside a project?** It only updates planfold on your computer.
- **Made the project before 1.3.0?** It has no version number in it, so planfold-update works out the closest version and tells you it's a guess.
- **Installed planfold before 1.3.0?** Install it again once to get the add-on.
- **Installed as a plugin?** Update planfold itself from `/plugin`. The command still handles your projects.
- **Using Codex?** It may ask for permission to download the new version, write to the skills folder, save the Git commit and delete the temporary download. Read each request, then allow it.
- It goes online only when you run it. [CHANGELOG.md](CHANGELOG.md) lists what changed in each version.

## Who reads what

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="images/pick-dark.png">
  <img alt="A grid of three jobs. Building the lamp room uses look.md, an example image and the builder agent. Researching foghorns uses sound.md and the researcher agent. Writing a letter uses story.md and a newly written writer agent. Effort is medium, low and high." src="images/pick-light.png">
</picture>

A subagent can't see your chat. For every job the main agent picks the files to read and an agent with the right tools. Agents are small files in your tool's own agent folder, such as `.claude/agents/` or `.codex/agents/`. There is one per *type* of job, and the main agent writes a new one only when none fits. Your tool may ask for permission before it writes there.

It also decides how hard each subagent works. It looks at the job and picks an effort level for it, if your tool has that setting. There is no fixed table: two jobs of the same type can get different levels. The idea of matching power to the job comes from [Superpowers](https://github.com/obra/superpowers), which does it by choosing the model. planfold keeps your model and changes the effort.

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

Measured in Claude Code, in one of my own game projects, in the desktop app with 12 MCP servers connected. Your numbers will differ. The 67,568 tokens were roughly:

| What was loaded | Tokens | How to avoid it |
| --- | ---: | --- |
| Built-in and app tools | 34,000 | Give the agent a short `tools:` list |
| List of installed skills | 10,000 | Same short `tools:` list |
| The assignment and your `CLAUDE.md` rules | 9,000 | `omitClaudeMd: true`, with the rules it needs in the agent file |
| MCP servers | 9,000 | Same short `tools:` list |
| Everything else | 6,000 | |

planfold tells the main agent to write its agents this way, so there is nothing for you to set up.

### Claude Code saves the most

How light an agent can get depends on your tool. planfold writes the right settings for the one you use.

| | Claude Code | Codex |
| --- | --- | --- |
| Normal subagent | 67,568 tokens | 24,236 tokens |
| Lean agent | 7,989 tokens | 18,362 tokens |
| Saved | 88% | 24% |
| Choose its tools one by one | Yes | No, only turn off apps and plugins |
| Leave out the list of skills | Yes | Yes |
| Leave out the project rules file | Yes | No setting found |

These are two different projects, so compare the savings inside each column, not the columns with each other. The Codex numbers come from one small test. The other tools weren't measured.

## See the difference yourself

Optional, for Claude Code. Once subagents have done a job or two in your planfold project, paste this there to see how many tokens each one loaded before it started:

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

This one is for Claude Code. Your subagents are already lean. Your main session still loads every skill and MCP server you have installed, including ones this project never uses. To clean that up, paste this in your project folder:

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

- planfold is made to run only when you call it. Claude Code, Codex, Cursor, Copilot and OpenCode have a setting for this. Elsewhere the skill itself tells the AI to stop if you didn't ask for it.
- It never overwrites an existing file and never pushes to GitHub.
- It writes the files in the language you are speaking.
- Large working files go into `raw/`, which stays out of Git. Back that folder up yourself.
- Everything it sets up is plain text. To change how a project works, edit its `AGENTS.md`.

## License

[MIT](LICENSE)
