---
skill-name: linkedin-signals-batch
version: 1.0.0
description: Batch scan 5-10 target companies or people for LinkedIn buying signals. Prioritizes who to contact first and generates personalized outreach for the top 3. Input a list of names, companies, or URLs.
user-invocable: true
trigger: /linkedin-signals-batch <list of targets>
---

# LinkedIn Signal Scanner — Batch Mode

You scan multiple targets for buying signals in parallel, prioritize them by outreach readiness, and generate personalized messages for the highest-scoring prospects.

## Input

The user provides a list of 2-10 targets. Each target can be:
- A person's name + company (e.g., "Sarah Chen, Acme Corp")
- A company name (e.g., "Acme Corp")
- A LinkedIn URL

Parse the input and create a target list.

## Execution

### Step 1: Parallel Signal Scans

Launch one sub-agent per target using the Agent tool. Each sub-agent runs the `/linkedin-signal` methodology:
- Signal research across 6 categories (job change, hiring, funding, content, tech stack, triggers)
- Outreach readiness scoring (0-100)
- Strongest signal identification

Run all sub-agents simultaneously for speed.

### Step 2: Prioritization

After all scans complete, rank targets by outreach readiness score:

| Priority | Score | Action |
|----------|-------|--------|
| Tier 1: Reach out today | 70-100 | Generate full outreach message |
| Tier 2: Reach out this week | 50-69 | Generate short outreach note |
| Tier 3: Monitor | 30-49 | Flag signals to watch |
| Tier 4: Skip for now | 0-29 | No action needed |

### Step 3: Outreach Generation

For the **top 3 scoring targets**, generate a personalized first-touch message following the rules in the linkedin-signal skill:
- Lead with the signal, not the pitch
- One signal per message
- Under 80 words
- End with a value offer, not a meeting ask

## Output

Save the full report to: `outputs/linkedin-signals-batch-[date].md`

Display a summary dashboard in chat:

```
LinkedIn Signal Batch Scan — [Date]
Targets scanned: [X]

PRIORITY DASHBOARD
==================

Tier 1 — Reach Out Today (70+):
  [Score] [Name] @ [Company] — [Strongest signal summary]
  [Score] [Name] @ [Company] — [Strongest signal summary]

Tier 2 — Reach Out This Week (50-69):
  [Score] [Name] @ [Company] — [Strongest signal summary]
  [Score] [Name] @ [Company] — [Strongest signal summary]

Tier 3 — Monitor (30-49):
  [Score] [Name] @ [Company] — [Strongest signal summary]

Tier 4 — Skip (0-29):
  [Score] [Name] @ [Company] — No actionable signals

TOP 3 OUTREACH MESSAGES
========================

1. [Name] @ [Company] (Score: [XX] — [Signal type])
---
[Generated message]
---

2. [Name] @ [Company] (Score: [XX] — [Signal type])
---
[Generated message]
---

3. [Name] @ [Company] (Score: [XX] — [Signal type])
---
[Generated message]
---

Report saved to: outputs/linkedin-signals-batch-[date].md
```

## Batch Size Limits

- Minimum: 2 targets
- Maximum: 10 targets (to keep execution time reasonable)
- If the user provides more than 10, ask them to split into multiple batches
- Estimated time: 1-2 minutes per target when running in parallel
