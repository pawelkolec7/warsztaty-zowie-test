---
name: router
description: Use at the start of EVERY task in this repo – maps the request to a path. Keywords (PL/EN): zmień, dodaj, popraw, agent, prompt, flow, brzmi źle, dziwnie, nie działa, commit, PR, plan, pytanie, jak, dlaczego, change, add, fix, sounds wrong, broken, question, how, why.
---

# Router

The first line of the reply is always: `→ Ścieżka: <name>`.

## Mapping

| Request | Path |
|---|---|
| Change to the agent's behavior, prompt, flow or knowledge | `agent-change` |
| "sounds wrong", "too long", "unnatural", reviewing text | `voice-check` |
| "commit", "PR", "push", "save changes" | `ship-change` |
| Unclear plan, "let's think it through", many open decisions | `grilling` |
| Agent behaves strangely, error, unexpected answer | `diagnosing-bugs` |
| Just a question | `answer` – no changes to files or to the agent |

## Rules

1. When the change is unclear, ask ONE question and wait.
2. When the task has more than 3 steps, first show a numbered plan and wait for approval.
3. When two paths fit, pick the one higher in the table and add the other as the next step.
4. When the chosen skill is not in `.claude/skills/`, say so and act according to its description in the table.

Done when: the reply starts with `→ Ścieżka: ...` and the chosen skill was run, or one clarifying question was asked.
