---
name: agent-change
description: Use when the Zowie agent needs to change – prompt, instructions, flow, intents, knowledge, escalation, greeting. Keywords (PL/EN): zmień agenta, dodaj do agenta, popraw prompt, nowy flow, eskalacja, powitanie, change agent, update prompt, new flow, escalation, greeting, Zowie.
---

# Changing the agent through the zowie MCP

## Steps

1. **Tools:** list the available `mcp__zowie__*` tools. Use only the ones that exist. If the server does not respond, stop and ask to check `ZOWIE_MCP_URL` and `ZOWIE_TOKEN`.
2. **Current state:** read the current configuration of the part that will change and show it (quote).
3. **Plan:** show the plan as "before → after" and name the MCP tool you will use.
4. **Approval:** wait for an explicit "yes". Without approval you save nothing.
5. **Change:** apply it through the `zowie` MCP, in the smallest possible scope.
6. **Verification:** read the state again and show what actually changed (before/after diff).
7. **Voice:** run the `voice-check` skill on the agent's new utterances.

## Rules

- Do not guess tool or field names. When something is missing in the MCP, say so plainly.
- Use only fictional customer data in examples and tests.
- If the change also touches files in the repo, finish with `ship-change`.

Done when: the change is saved in Zowie, the before/after diff was shown and voice-check has no ❌ (or fixes were proposed).
