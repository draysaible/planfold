---
name: planfold-update
description: Optional add-on for planfold. When a new version is out, updates planfold on this computer and, if the user wants, the rules of a project made with it. Runs only when the user calls planfold-update by name.
disable-model-invocation: true
---

# Planfold update

If the user didn't call planfold-update by name, stop here and don't change anything.

There are two separate things to update, and the user decides on each one:

- **planfold on this computer.** Every project they make from now on uses it.
- **The project that is open.** It has its own copy of the rules in `AGENTS.md`, and keeps working with them if nothing is changed.

Ask about them one at a time: first the computer, and only after the answer, the project. Change nothing before the user answers. If you can't ask, show what you found and stop. While this runs, don't load or call any other skill. Speak the user's language, in plain words, without showing raw diffs unless asked.

## 1. Look

1. Clone `https://github.com/draysaible/planfold` into the system's temporary folder, never inside the project, with its tags. If the tool's sandbox blocks it, ask for permission to run the clone outside the sandbox. If it still fails, say so and stop.
2. New version: the last line of `skills/planfold/assets/AGENTS.md` in the clone, `<!-- planfold <version> -->`.
3. Installed version: the same line in the `planfold` folder next to this skill's own folder. If the line is missing, it is older than 1.3.0.
4. Project: is there an `AGENTS.md` made by planfold in the open folder? Look for the same line in it, or for planfold's sections if the line is missing.

If everything is current, say so in one sentence, clean up and stop.

## 2. planfold on this computer

Skip this if the installed version is current. Otherwise tell the user the two version numbers and what changed, from `CHANGELOG.md` in the clone, in a few sentences. Say that only new projects are affected. Ask whether to update. The changes go in the same message as the question; without them the user can't decide.

If they agree:

- **Installed as a Claude Code plugin** (this skill's folder is inside Claude Code's plugin folder): don't touch the files. Tell them to update it from `/plugin`.
- **Listed in the lock file of the `skills` installer** (`~/.agents/.skill-lock.json`, or `skills-lock.json` in a project): run `npx skills update planfold planfold-update -y`, with `-g` for the global one, `-p` for a project one.
- **Anything else:** replace the contents of the installed `planfold` and `planfold-update` folders with the ones from the clone. If the user edited the installed files, show that first and ask.

Skills folders are often write-protected. If the write is blocked, ask for permission to do it outside the sandbox. If that isn't possible, give the user the one command that does it, to run in their own terminal, and go on to the project.

Check that the installed version line is now the new one. If this skill's own `SKILL.md` changed, read the new one and go on from step 3 there.

## 3. The open project

If the open folder isn't a planfold project, say that existing projects stayed as they were, and that they can run this command inside one whenever they want. Then go to step 5.

If the project is behind, compare three texts: the template of the version it was made with (`git show v<version>:skills/planfold/assets/AGENTS.md` in the clone), the new template, and the project's `AGENTS.md`. Do the same with the project's agent file line and the entry for that tool in `references/tools.md`. The project may be in another language; compare by meaning, not wording.

| What you find | What you do |
| --- | --- |
| planfold added a rule | Offer it |
| planfold changed a rule, the project still has the old one | Show old and new, offer the change |
| planfold changed a rule, the project changed it too | Say that this is a rule they changed themselves, show both, let them choose |
| planfold removed a rule, the project still has it | Offer to remove it |
| Only the project changed or added something | Leave it alone. Don't list it as a problem |

If the project has no version line, compare it with the template of each tag and take the closest one. Say that this is a guess, and where you can't tell whether the user changed a rule or it is just old, say that too.

If no rules differ, the project is current even if its version line is older or missing. Say so, ask nothing and leave the file alone.

Leave out rules listed as skipped in the version line, unless planfold has changed them again since.

Show a short numbered list: what each change does for this project, in a sentence. Say that the project works fine without them. Ask which ones they want: all, some or none.

## 4. Write what they chose

- Change only the chosen rules in `AGENTS.md`, in the language of that file. Keep everything else word for word, including the title, the project's own rules and "Specific to this project".
- Don't touch `plan.md`, `status.md`, topic files, `checks/`, `examples/` or the work itself.
- If a chosen rule affects the project's existing agent files, show which ones and ask separately.
- Make the last line `<!-- planfold <new version> -->`. If they turned something down, add it in a few words, so it isn't offered again: `<!-- planfold 1.3.0 · skipped: visual examples rule -->`. Do this even if they turned everything down.
- Commit only the files you changed, as one commit, so it can be undone in one step. Leave other uncommitted work out of it. If `AGENTS.md` itself already had uncommitted changes, ask before you start. If the folder doesn't use Git, skip this. If Git has no name and email set, ask the user which to use; don't make them up.

## 5. Finish

Delete the temporary folder. If you can't, tell the user where it is. Tell the user, in two or three sentences, what was updated, what stayed the same, and, if the project changed, that they should open a new session so the new rules load.
