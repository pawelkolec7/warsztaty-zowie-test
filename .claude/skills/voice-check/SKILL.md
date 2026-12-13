---
name: voice-check
description: Use to review how the agent sounds on the phone, and after every agent change. Keywords (PL/EN): brzmi źle, za długo, nienaturalnie, sprawdź głos, ton, czy to dobrze brzmi, sounds wrong, too long, unnatural, check voice, voice, tone.
---

# Voice check

Run the checklist for every agent utterance under review.
For every ❌, give a corrected version right away. The agent speaks Polish, so corrections stay in Polish.

## Checklist

| # | Criterion | ✅ when |
|---|---|---|
| 1 | Length | max 2 sentences, ~25 words per turn |
| 2 | Formatting | no markdown, lists, emoji, links or brackets |
| 3 | Numbers and dates | speakable: „szesnastego grudnia”, „dwieście złotych”, not „16.12”, „200 zł” |
| 4 | Questions | one question at a time, at the end of the turn |
| 5 | Confirmation | key data (name, number, date, amount) is repeated back to the customer |
| 6 | Escalation | a clear condition and a sentence for handing over to a human |

## Output format

```
Utterance: "<quote>"
1 Length ✅
3 Numbers ❌ → "<corrected version>"
...
```

End with a **Top 3 fixes** section: the three changes with the biggest impact, most important first.

Done when: every utterance has 6 ✅/❌ ratings, every ❌ has a fix, and the Top 3 fixes list is there.
