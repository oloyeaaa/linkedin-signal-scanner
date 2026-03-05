<p align="center">
  <img src="banner.png" alt="LinkedIn Signal Scanner Banner" width="100%" />
</p>

# LinkedIn Signal Scanner for Claude Code

An AI-powered tool that scans LinkedIn profiles and companies for buying signals, scores outreach readiness, and generates personalized signal-led messages. Built as Claude Code skills.

Stop guessing who to contact. Let signals decide.

## What It Does

Input a person, company, or LinkedIn URL. The tool scans for buying signals across 6 categories, scores outreach readiness (0-100), and writes a personalized first-touch message anchored to the strongest signal.

### 6 Signal Categories

| Signal | What It Detects | Why It Matters |
|--------|----------------|----------------|
| **Job Change** | New roles, promotions, company changes | New leaders buy tools in the first 90 days |
| **Hiring** | Open GTM roles, team scaling | Hiring = budget allocated |
| **Funding & Growth** | Raises, revenue milestones, launches | Post-raise companies deploy capital fast |
| **Content & Pain Points** | LinkedIn posts, topics, questions | Reveals current priorities and pain points |
| **Tech Stack** | Current tools, gaps, tool changes | Missing tools = opportunity |
| **Trigger Events** | Expansion, restructuring, awards | Events create urgency to act |

### Outreach Readiness Scoring

| Score | Level | Action |
|-------|-------|--------|
| 90-100 | Fire | Multiple hot signals. Reach out today. |
| 70-89 | Hot | Strong signals. Reach out this week. |
| 50-69 | Warm | Some signals. Worth a touchpoint. |
| 30-49 | Cool | Limited signals. Monitor for now. |
| 0-29 | Cold | No actionable signals. Skip. |

## Installation

### Prerequisites
- [VS Code](https://code.visualstudio.com/) or Cursor
- [Claude Code extension](https://marketplace.visualstudio.com/items?itemName=anthropic.claude-code) installed
- Active Claude Code subscription

### One-Command Install

```bash
git clone https://github.com/oloyeaaa/linkedin-signal-scanner.git
cd linkedin-signal-scanner
bash install.sh
```

## Usage

### Single Target Scan
```
/linkedin-signal Sarah Chen, Acme Corp
/linkedin-signal https://linkedin.com/in/sarahchen
/linkedin-signal Acme Corp
```

Scans one person or company across all 6 signal categories. Returns a readiness score, signal breakdown, and a personalized outreach message.

### Batch Scan (2-10 targets)
```
/linkedin-signals-batch Sarah Chen Acme Corp, John Doe Beta Inc, Jane Smith Gamma Co
```

Scans all targets in parallel. Returns a prioritized dashboard ranking who to contact first, with outreach messages for the top 3.

### Generate PDF Report
```
/linkedin-signal-report-pdf
```

Generates a branded PDF from the most recent scan — single or batch.

## Example Output

```
LinkedIn Signal Scan: Sarah Chen @ Acme Corp

Outreach Readiness: 82/100 (Hot)

Signals Detected:
  [Hot]  Job Change: Started as VP Marketing 3 weeks ago
  [Warm] Hiring: 4 open GTM roles (2 SDRs, 1 Marketing Manager, 1 RevOps)
  [Hot]  Funding: Series B ($18M) closed 2 months ago
  [Warm] Content: Posted about "rebuilding outbound from scratch" 6 days ago
  [Cold] Tech Stack: Running HubSpot + Apollo (stable)
  [Warm] Trigger: Opened new Austin office last month

Strongest Signal: Job Change — New VP Marketing, 3 weeks in

Recommended Outreach:
---
Sarah, saw you just stepped into the VP Marketing role at Acme.
The first 90 days usually involve rebuilding the outbound motion
from the ground up — especially post-Series B.

I put together a signal-based pipeline framework specifically for
new marketing leaders inheriting an outbound team. Might save you
some diagnostic time.

Happy to send it over if useful.
---

Timing: Reach out this week.
```

## How People Use This

1. **Founders doing outbound** — Stop spraying cold emails. Scan your prospect list, find who has active buying signals, reach out with context.
2. **SDR teams** — Prioritize your daily outreach list based on signal strength instead of alphabetical order.
3. **GTM consultants** — Run batch scans for clients to show them which prospects to prioritize. Attach the PDF to your deliverable.
4. **AI automation agencies** — Offer "signal-led prospecting" as a service. Run the tool, send the report, close the retainer.

## Project Structure

```
linkedin-signal-scanner/
  skills/
    linkedin-signal/skill.md             # Single target scanner
    linkedin-signals-batch/skill.md      # Batch scanner + prioritizer
    linkedin-signal-report-pdf/skill.md  # PDF report generator
  install.sh                              # One-command installer
  banner.png                              # Repo banner
  README.md                              # This file
```

## Related Tools

- [GTM Audit Tool](https://github.com/oloyeaaa/gtm-audit-tool) — Full go-to-market audit with 5 parallel agents

## License

MIT — free to use, modify, and distribute.
