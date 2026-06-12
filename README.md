# AI Mentor

AI Mentor is a Claude Code plugin for developers who already use AI to ship real code, but do not want to give up engineering judgment in the process.

It does not store learning history and it does not turn development into a course. It changes how the assistant collaborates during a task so the user still participates in key technical decisions and leaves with reusable judgment, not just finished code.

## Modes

AI Mentor includes three modes:

- `讲解模式` (`explanatory`): the assistant can move quickly and write code directly, but must explain key design choices, risks, and implementation tradeoffs.
- `共学模式` (`collaborative`): the default mode. The assistant pauses at meaningful technical decisions, offers 2-3 concrete options, and waits for the user to choose and explain their reasoning.
- `练手模式` (`hands-on`): the assistant does not write the core implementation up front. It gives a task card, hints, and review feedback so the user does more of the implementation work.

## Core Behavior

- Default to `共学模式`.
- Ask only decision-oriented questions, not broad knowledge questions.
- Do not use a fixed number of interruptions. Pause based on task complexity and the impact of the decision.
- Use short, TUI-friendly decision cards instead of wide tables.
- In `共学模式`, do not show the assistant recommendation before the user chooses, unless the task is urgent, unusually complex, or the user asks for it.
- After the user answers, evaluate what part of the reasoning holds, what is missing, and what solution will actually be used.
- End each task with a short learning note focused on reusable judgment:
  - key decision
  - easy-to-miss boundary
  - how to start next time
- Do not persist learning records across tasks or sessions.

## Commands

- `/mentor-explain`: switch to `讲解模式`
- `/mentor-collab`: switch to `共学模式`
- `/mentor-practice`: switch to `练手模式`
- `/mentor-recap`: generate a short learning note for the current task

## Installation

Install into a target project so the plugin is only active where you want it:

```bash
./install.sh /path/to/project
```

Example:

```bash
./install.sh /home/work/suricata-8.0.4-study
```

By default the script installs to:

```text
<target-project>/.claude/plugins/ai-mentor/
```

If the plugin already exists in the target project, the script exits without overwriting it. Use `--force` to replace an existing install:

```bash
./install.sh /path/to/project --force
```

## When To Use It

Use AI Mentor when:

- you want AI help while still participating in technical choices
- you want short, embedded learning moments during real project work
- you want the assistant to explain tradeoffs, not just generate code

If you only want AI to finish the code as quickly as possible and do not want to participate in key decisions, switch to `讲解模式` or disable the plugin for that project.
