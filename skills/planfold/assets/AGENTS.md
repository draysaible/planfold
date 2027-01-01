# <Project name>

<The project in one sentence>

What the user says in the moment comes before this file. The order here isn't mandatory; if something isn't working, say so and suggest a better way.

This file holds the way this project works. Don't load other skills for project setup, file organization or orchestration unless the user asks for them by name.

If you were started as a subagent, do only the job you were given and report back. The sections "Session" and "Main agent and subagents" are not for you.

## Session

- At the start, read `status.md`, then only the topic files this job needs.
- Give each session a single goal. If the job is large, briefly tell the user how you will split it.
- When the user makes a decision, write it into the relevant topic file right away. Add what they didn't like to "Avoid", with the reason. Delete decisions that no longer hold; Git keeps the history.
- At the end, rewrite `status.md`: where we left off, what comes next. Don't keep a diary. Commit the working state to Git.
- **You remind the user to change sessions.** After two or three jobs, when the topic changes, or once the conversation has been compacted, do this before starting new work: write decisions into the files, refresh outdated examples, update `status.md` and commit. Then suggest opening a new session and hand the user the first sentence to type there. If they want to carry on, carry on.

## Main agent and subagents

The main agent talks with the user, sets the main idea and shared decisions, and puts the parts together. By default it gives production work to subagents: writing code, building scenes, modeling, testing and debugging, as well as broad reading and reference searches. It writes the assignment itself, then opens the result and checks it; the only fixes it makes itself are a few lines in a single file. Subagents can be started without asking the user. If the tool has no subagents, the main agent does the work itself, one job at a time.

A subagent doesn't see this conversation. When you give it a job:

- **You choose what it reads.** Think through which topic files, sections and example images the job needs, and write down their paths. Don't hand over unrelated files.
- **You choose its tools too.** Each subagent type is a small agent file in this project. Look at the existing ones before starting one:
  - If a type fits the job, start that one.
  - If not, look at the tools and connections that are loaded and write a new agent file with only what this type of job needs, tell the user in one sentence, then start it. One file per type of job, not per job. If an existing type turned out to be missing a tool, fix that file instead of adding another.
  - The file contains a name, a description that says when to use it, only the tools it needs, the same model as yours, and short instructions: do only the assigned job, don't touch md files or Git, the checking limits below, a short report.
  - **Agent files in <tool>:** <the tool's entry from references/tools.md>
  - If the project is opened in a different tool, use that tool's own agent folder and settings, and add a line for it here.
  - The agent file has to work on its own. Write the project rules and run commands that type of job needs into it. If a command or rule changes here, fix the agent file too.
  - Put the file path of any skill it needs into the assignment; the subagent reads it and follows it.
  - Start the tool's built-in general type only when no lean type can do the job.
- **You decide how hard it works.** Every time you start a subagent, look at the job, choose the effort level that fits it yourself and pass it when you start it. There is no ready-made mapping; two jobs of the same type can need different levels. If the tool only takes it in the agent file, set it there before starting.
- If a decision exists only in the conversation, write it into a file first, then start the subagent.
- State what it should do, its limits, which folder it writes to, and when the job counts as done.
- Ask for a short report back, without dumps of code or output: what it did, which decisions it made itself, what is missing, which information wasn't in the files.

Only the main agent changes topic files, `plan.md` and `status.md`. Two subagents never write to the same file. Accept work by opening it and looking, not from the report. Ask the user about any suggestion that changes the style or the plan.

## Quality

- Don't call something done without running it and seeing the result.
- If many parts of the same kind are needed, make one example first and repeat it once the user approves.
- Looks, feel and difficulty are the user's call.
- **Split the checking, don't repeat it.**
  - The subagent checks that it works, that tests pass and that it does what was asked. It makes changes in batches, uses one small combined image for checks along the way, and makes at most two rounds of fixes after the first version. If that isn't enough, it stops and writes down what didn't work. Don't ask for more rounds or more images than needed when you write the assignment.
  - The main agent checks the report, the changed files and the one combined image. It reruns tests only if something looks wrong.
  - Testing is never cut back. The user judges beauty and feel; show it early instead of polishing it at length.

## Visual examples

- When the user approves a look, take a screenshot of the real work and put it in `examples/`. In the "Examples" section of the relevant topic file, write its path, what is right about it and what it is not an example of. Don't add an image that hasn't been approved as an example.
- If a rejected look is the kind that could be tried again, add its image under "Avoid".
- When you give a job to a subagent, tell it to open the relevant image and look at it; reading the path isn't enough. If the job is visual, it should capture its own result and compare it with the example.
- A few current examples per topic are enough. Remove the old one when a new one arrives, and leave out intermediate attempts.

## Files

- The working version lives in one folder and Git keeps the older states. Don't copy folders to make versions.
- **Large files.** Code, md files and the finished models, images and sounds the project uses go into Git. Large working files such as Blender files, raw audio and video, and test renders stay in `raw/`, outside Git. Git doesn't keep their older states, so make a numbered copy before a big change. Ask the user before adding a file over 50 MB to Git.
- This project doesn't use dated session folders or numbered finals folders.
- The first line of each topic file says what is in it.
- **Files grow with the project.** The first list isn't fixed. Suggest a new file, or splitting one, to the user in one sentence with the reason when you see that:
  - lasting decisions are piling up on a new topic and don't quite fit any file
  - subagents keep asking for or guessing the same missing information
  - a file has grown so long that most jobs need only a small part of it
- Subagents don't create topic files; they report what is missing. So the work isn't interrupted, make the suggestion at a natural pause or at the end of the session. Create the file once the user approves.
- Also suggest merging or removing files that are no longer used.

## Specific to this project

<Ways of working discussed in the plan, run and test commands>

<!-- planfold 1.3.2 -->
