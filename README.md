**English** · [简体中文](README.zh-CN.md) · [Español](README.es.md) · [Português (Brasil)](README.pt-BR.md) · [日本語](README.ja.md) · [Türkçe](README.tr.md)

**planfold** turns a planning conversation into project files your AI can work from in every later session.

Tested with **Claude Code** and **Codex**. [Five other tools](#what-you-need) should work too.

[Why planfold](#why-planfold) · [Install](#install) · [How it works](#how-it-works) · [How to give work](#how-to-give-work) · [Updating](#updating) · [Learn more](#learn-more)

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="images/hero-dark.png">
  <img alt="planfold: three sentences from a planning chat, each connected to the project file it ends up in. Decisions go to story.md and look.md, a rejected idea goes under Avoid in gameplay.md." src="images/hero-light.png">
</picture>

You talk a big project through with your AI. When the plan is ready, you run planfold in the same chat. It creates a project folder that holds what you decided, what you rejected and why, what is still open, and how the AI should work there.

It is made for projects that take many sessions, such as a game or an app. For a small job, just ask for it directly.

## Why planfold?

Many AI project setups come with the answers already filled in: which files to create, what goes in each one, which agents to use, which steps to follow. A story game and a shop app start from the same kit. New AI models follow written instructions closely, so they may also fill in files and follow steps your project doesn't need.

**planfold starts from your plan.** The AI reads what you decided and chooses the files, agents and checks this project needs. You see the files and approve them before it creates any.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="images/why-dark.png">
  <img alt="A story game and a shop app, set up in two ways. With a ready-made setup, both get requirements.md, architecture.md, roadmap.md and tasks.md, and the agents analyst, architect and developer. With planfold, the game gets story.md, gameplay.md and look.md with modeling and sound agents, and the shop gets products.md, orders.md and payment.md with design and code agents." src="images/why-light.png">
</picture>

|  | Ready-made setup | planfold |
| --- | --- | --- |
| **Files** | A set list for every project | Chosen from your plan |
| **Agents** | Set roles | Written when the work needs them |
| **Checks** | Set steps for every job | Only what this job could break |
| **As the project grows** | You adapt the setup | The AI suggests new files, and splits or removes old ones with your approval |

planfold has ground rules too, and four files are the same in every project: `AGENTS.md`, `CLAUDE.md`, `plan.md` and `status.md`. The rules say what the AI has to decide and leave the answer to it. If you want every project to look the same, a ready-made setup may suit you better.

## Install

### What you need

| Tool | Status |
| --- | --- |
| Claude Code 2.1.292 or later | Tested |
| Codex | Tested. Trust the project folder, or Codex ignores its agent files |
| Cursor, GitHub Copilot, OpenCode, Antigravity, Kiro | Prepared from their documentation, not tested yet |

You also need [Git](https://git-scm.com). A normal ChatGPT or Claude chat in the browser isn't enough, because planfold creates files on your computer.

### Let your AI install it

Paste this into your tool:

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

Your tool may ask for permission along the way. Installing only downloads this repository, copies the skills into your skills folder and deletes the temporary download. If a request is for anything else, ask why before you allow it.

### Or use the terminal

With [Node.js](https://nodejs.org) installed, run this and pick what to install, and for which tools:

```sh
npx skills add draysaible/planfold -g
```

This uses the open source [skills](https://github.com/vercel-labs/skills) installer, which sends anonymous usage data. Set `DISABLE_TELEMETRY=1` to turn that off.

### Commands

Start a new session and type the first command. If it shows up in the list, you're ready.

| | Start a project | Update (optional add-on) |
| --- | --- | --- |
| Claude Code | `/planfold` | `/planfold-update` |
| Codex | `$planfold` | `$planfold-update` |
| Claude Code, installed as a plugin | `/planfold:planfold` | `/planfold-update:planfold-update` |

In other tools, pick planfold from the list of skills.

<details>
<summary>Other ways to install, update and remove</summary>

**By hand, on macOS, Linux or Git Bash**

```sh
git clone https://github.com/draysaible/planfold.git
mkdir -p ~/.agents/skills
cp -r planfold/skills/planfold ~/.agents/skills/
```

For the optional add-on, also run:

```sh
cp -r planfold/skills/planfold-update ~/.agents/skills/
```

**By hand, in Windows PowerShell**

```powershell
git clone https://github.com/draysaible/planfold.git
New-Item -ItemType Directory -Force "$HOME\.agents\skills" | Out-Null
Copy-Item -Recurse planfold\skills\planfold "$HOME\.agents\skills\"
```

For the optional add-on, also run:

```powershell
Copy-Item -Recurse planfold\skills\planfold-update "$HOME\.agents\skills\"
```

For Claude Code, use `.claude` instead of `.agents` in all of them.

**As a Claude Code plugin**

```text
/plugin marketplace add draysaible/planfold
/plugin install planfold@planfold
```

For the optional add-on, also run:

```text
/plugin install planfold-update@planfold
```

**Update without the add-on:** install it again. This updates planfold for new projects only. **Remove:** delete the `planfold` and `planfold-update` folders from your skills folder. Projects you already made keep working, because their rules live in their own folder.

</details>

## How it works

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="images/flow-dark.png">
  <img alt="Four steps. 1 Talk: plan in a normal chat. 2 /planfold: it shows the files and you approve. 3 Work: subagents build and the main agent checks. 4 Fresh session: after two or three large jobs the agent saves and suggests a new session. Steps 3 and 4 repeat for the whole project." src="images/flow-light.png">
</picture>

<sub>In Codex, type `$planfold` instead of `/planfold`.</sub>

### 1. Talk

Open your tool anywhere and plan the project. The skill isn't running yet. To get started:

```text
I want to make <your project>. Let's only plan for now, don't create any files.
Ask me one question at a time. Tell me when you disagree or see a better way.
```

### 2. Fold

When the plan feels solid, type this in the same chat. In Codex, type `$planfold`.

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

Here is one of those files, unedited, from a test run in Claude Code:

```markdown
Gameplay: what the player does each night, how they move, and the game's length and space.

## Decisions

- Each night the player keeps the lamp burning and reads one letter.
- The player walks, never runs.

## Avoid

- Jump scares: they would ruin the quiet.
- A timer on screen: it makes the night feel like a task.

## Open questions

- Can the player leave the lighthouse?
- How many nights does the game last?
```

planfold writes the files in the language you are speaking.

Steps 3 and 4 are your everyday work. The next section covers both.

## How to give work

Open your tool **in the new folder** and type:

```text
Read status.md and let's start with the next job.
```

**Put several small jobs in one message.** Jobs of the same kind share one agent, so it starts up only once. Different kinds go to different agents, at the same time if they don't depend on each other.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="images/give-dark.png">
  <img alt="One message asks for a door, a window, a skirting board and a slow door creak. The modeler agent gets the three models and checks only checks/models.md. The sound agent gets the creak and checks only checks/sounds.md." src="images/give-light.png">
</picture>

**Say what you want and how it should feel.** Leave the steps to the agent, unless a step matters to you.

**A small correction?** Ask right away and for the same agent, because it still knows the job:

```text
Have the same subagent lower the door handle a little. Keep the rest.
```

**A big new job?** Give it on its own, so a fresh agent takes it. An agent that has been running for a long time rereads its whole history at every step.

The main agent opens and checks each result. You judge how it looks and feels. Approved looks are saved as screenshots in `examples/`, so later jobs can see what right looks like. If your tool has no subagents, the main agent does the work itself.

### When to open a new session

As a chat grows, earlier decisions get harder to keep track of. After two or three large jobs the agent saves the decisions, commits to Git and hands you the first line for a new session. Open one and paste it.

## What the project rules do

- The agent does what the job needs, then stops. It doesn't add checks, files or extra rounds just to be safe.
- If a subagent gets stuck, the agent doesn't send the same job again as it is. It finds out why, then changes the approach or asks you.
- The agent can start subagents without asking you, and saves progress as Git commits on your computer. It doesn't push to GitHub.
- Large working files go into `raw/`, outside Git. **Back that folder up yourself.**
- You can change any rule while planning, or later in `AGENTS.md`.

[Read the complete rules](skills/planfold/assets/AGENTS.md) before you install, if you like.

## Lighter subagents

A normal subagent loads every tool, skill and server you have connected before it starts. planfold has the main agent write small agents that carry only what the job needs.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="images/cost-dark.png">
  <img alt="Tokens loaded before work starts. Default subagent: 67,568. With only the tools it needs: 12,167. With only the rules it needs as well: 7,989." src="images/cost-light.png">
</picture>

This is one of my own game projects in Claude Code, with 12 MCP servers connected. In a small, separate test in Codex, startup went from 24,236 to 18,362 tokens. Your numbers will differ. [How this was measured, and how to save more](docs/token-usage.md).

### OpenAI and Anthropic describe the same ideas

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="images/sources-dark.png">
  <img alt="Three planfold habits, each connected to a published source. Short rules with separate topic files: OpenAI, February 2026. Focused subagents: Anthropic, September 2025. New sessions that pick up the work: Anthropic, November 2025." src="images/sources-light.png">
</picture>

Read the originals: [Harness engineering](https://openai.com/index/harness-engineering) (OpenAI), [Effective context engineering for AI agents](https://www.anthropic.com/engineering/effective-context-engineering-for-ai-agents) and [Effective harnesses for long-running agents](https://www.anthropic.com/engineering/effective-harnesses-for-long-running-agents) (Anthropic). Neither company made, tested or endorsed planfold, and the way it combines these ideas is its own.

## Updating

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="images/update-dark.png">
  <img alt="You update planfold on your computer once. New projects start with the new rules. Projects you already made keep their own rules until you open one and run /planfold-update, where you pick the changes." src="images/update-light.png">
</picture>

<sub>In Codex, type `$planfold-update` instead of `/planfold-update`.</sub>

New projects use the planfold version on your computer. Projects you already made keep their own rules until you approve a change.

The optional `planfold-update` add-on handles both. Open a project and run it. It first asks about planfold on your computer, then shows the new rules for this project, and you take all, some or none. It never touches your plan, your topic files or the work itself.

If you take none, your rules stay as they are. It only notes what you skipped in the last line of `AGENTS.md`, so it doesn't ask again, and commits that.

Didn't add it when you installed? Run the same install again. [See an example and the details](docs/updating.md).

## Learn more

- [How the agent picks files, tools and effort for each job](docs/how-it-works.md)
- [Updating, step by step](docs/updating.md)
- [Token measurements, and why small jobs are cheaper together](docs/token-usage.md)
- [Claude Code: measure your own subagents and lighten your main session](docs/claude-code.md)
- [What changed in each version](CHANGELOG.md)

## Feedback

Tried it in a tool that isn't tested yet? [Tell me how it went](https://github.com/draysaible/planfold/issues/new?template=tool-report.yml). Found a problem or a mistake in a translation? [Open an issue](https://github.com/draysaible/planfold/issues).

## License

[MIT](LICENSE)
