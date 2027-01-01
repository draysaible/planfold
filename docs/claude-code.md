[← Back to planfold](../README.md)

# Extras for Claude Code

Both are optional. planfold works without them.

## See the difference yourself

Once subagents have done a job or two in your planfold project, paste this there to see how many tokens each one loaded before it started:

```text
Find the transcripts of this project's latest subagents, under
~/.claude/projects/<project>/<session>/subagents/.
For each one, take the first assistant message and add input_tokens, cache_read_input_tokens
and cache_creation_input_tokens.
Show me a table with agent type, job and startup tokens. Don't change any file.
```

Compare the result with [the measurements here](token-usage.md), or run the same prompt in a project you made without planfold.

## Make your main session lighter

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
