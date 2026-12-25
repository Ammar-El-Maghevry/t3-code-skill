---
name: t3-code
description: Delegate coding work to an agent running inside the T3 Code desktop app (Gemini, Codex and other providers) through its bundled `t3` command line tool. Use when the user asks to run, continue or check a task in T3 Code, or names a model that T3 Code provides, such as Gemini 4 Carbon.
---

# T3 Code

T3 Code ships a `t3` command that talks to the running app. Use it instead of controlling the screen: threads started this way also appear in the app.

## Requirements

- T3 Code is installed, open, and signed in to the provider. Signing in is the user's job.
- `t3` is on `PATH`. If it is missing, ask the user to open the app once so it can write the command.

## Run a task

Write the prompt to a file, then:

```sh
scripts/t3-task.sh start <project-dir> <prompt-file> [title]
scripts/t3-task.sh send <thread-id> <prompt-file>
scripts/t3-task.sh status <thread-id>
```

`start` adds the directory to T3 Code if needed, waits for the agent, and prints the reply on stdout and the thread id on stderr. Capture both (`2>&1`) if you need the id. Use `send` with that id for follow-ups, so the agent keeps its context. Long tasks can take many minutes: run them in the background.

The defaults are provider `antigravity` and model `gemini-4-carbon`. Override them with `T3_PROVIDER` and `T3_MODEL`. Availability depends on the account. If a model is not offered, `t3` rejects it and prints the models that are.

| Exit code | Meaning |
| --- | --- |
| 0 | The agent finished |
| 1 | The run failed, or `t3` reported an error |
| 2 | The agent is waiting for an answer. Read it with `status`, then `send` the reply |
| 64 | Wrong arguments |

## Rules

- Threads may run with full access to the machine (`runtimeMode` in `t3 thread list --json`). Use a dedicated branch or worktree, and say in the prompt what the agent must not do, such as committing, pushing or editing outside the project.
- The provider receives the prompt and any file the agent reads. Do not send secrets, and confirm that the user accepts sharing the code.
- One writer per directory. Do not edit files while a thread is working there.
- A reply saying "done" is not proof. Read `git diff` and run the tests yourself before reporting success or pushing.
- Give each prompt one bounded piece of work, the files to read first, and the checks that must pass.
