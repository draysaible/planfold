[← Back to planfold](../README.md)

# Updating

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../images/update-dark.png">
  <img alt="You update planfold on your computer once, for example from 1.3.0 to 1.4.0. New projects start with the new rules. Projects you already made keep their own rules until you open one and run /planfold-update, where you pick the changes." src="../images/update-light.png">
</picture>

Each project has its own copy of the rules, so it only changes when you approve it. With the optional [planfold-update add-on](../README.md#install), one command takes care of both planfold and your projects.

**1. Open the project you want to bring up to date** and type this (`$planfold-update` in Codex):

```text
/planfold-update
```

**2. It asks about planfold on your computer first.** The version numbers and changes here are made up:

```text
planfold on this computer: 1.3.0. New version: 1.4.0.
This affects only the projects you make from now on. Update it?
```

**3. Then it asks about the open project.** You can take all, some or none. If you take none, your rules stay as they are; it only notes what you skipped in the last line of `AGENTS.md` and commits that:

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
- **Installed as a plugin?** Update planfold itself from `/plugin`. `/planfold-update:planfold-update` still handles your projects.
- **Using Codex?** It may ask for permission to download the new version, write to the skills folder, save the Git commit and delete the temporary download. If a request is for anything else, ask why before you allow it.
- It goes online only when you run it. [CHANGELOG.md](../CHANGELOG.md) lists what changed in each version.
