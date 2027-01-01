---
name: planfold
description: Turns a plan worked out in conversation into the folder for a large project - topic files chosen from the plan, decisions, working rules and Git. Runs only when the user types /planfold.
disable-model-invocation: true
---

# Planfold

Turn the plan built in this conversation into a folder that later sessions can pick up from. Runs once. After that, the project's own `AGENTS.md` decides how sessions behave.

This skill does not decide how the project moves forward; the plan does. Don't apply a ready-made list of phases or files. Anything the user says comes before this file.

While this skill runs, don't load or call any other skill, including ones for project setup, file organization, orchestration or memory. Everything the setup needs is written here. Write the files in the language the user is speaking.

## 1. Gather the plan

Take these from the conversation: what is and isn't being made, firm decisions, open questions, the riskiest part, the first working version, and any phases or ways of working that were discussed.

Don't count a suggestion the user hasn't approved as a decision. If something missing or contradictory would change the folder or the first job, ask. Write the rest down as open questions.

## 2. Show what you will create

Briefly show the folder path and the files, with what goes into each. Create them once the user approves. If the user hasn't named a place, suggest `<Project name>/` in the folder where they keep their projects. Don't create it inside a notes vault such as Obsidian.

Every project has:

- `AGENTS.md` · from [the template](assets/AGENTS.md), adapted to the project
- `CLAUDE.md` · only the line `@AGENTS.md`
- `plan.md` · what the project is, its limits, its phases. The next phase in detail, later ones in a sentence each
- `status.md` · where we left off, what comes next

Topic files come out of the plan. A topic becomes a file only if there is a decision or a serious open question about it. For example `story.md` and `characters.md` in a story game, `puzzles.md` in a puzzle game. The rest are added as the project moves along.

## 3. Write

Every topic file follows this layout. Leave out headings that would be empty:

- First line: what is in the file, in one sentence. The main agent uses it to choose what a subagent should read.
- **Decisions** · the ones in force
- **Avoid** · what the user didn't like, and why
- **Examples** · paths of approved images or files, what is right about them and what they are not an example of. Images live in `examples/`
- **Open questions**

Write only what was discussed; don't fill gaps with guesses. Keep each piece of information in one file.

## 4. Finish

Don't overwrite an existing file. Start Git in the folder, add a `.gitignore` that suits the project type and make the first commit. If the project will produce large working files, create a `raw/` folder and list it in `.gitignore`. Don't push to GitHub.

Tell the user the folder's path, the files that were created, and a sentence they can type in the first session. Don't start the first job.
