---
name: dob-wallet-pnl-calculator
description: Static wallet P&L sanity-check calculator for comparing deposits, withdrawals, holdings value, and rough realized vs unrealized results.
---

Use this skill when the user wants a quick wallet-level P&L sanity check, or wants a local static calculator they can run without a hosted service.

Workflow:
1. Read `references/usage.md` first.
2. Read `references/formula.md` when you need exact math or scope boundaries.
3. If the user wants the interactive calculator locally, run `scripts/serve-local-calculator.sh` in the installed copy, or `bin/serve-local.sh` inside the repo clone.
4. If the user wants a plain folder copy of the app, run `scripts/copy-calculator.sh` in the installed copy, or `bin/copy-calculator.sh` inside the repo clone.
5. Keep limitations explicit: this is a rough wallet-level calculator. It does not do tax-lot accounting, it does not handle internal wallet transfers, and it depends on the remaining cost basis estimate being reasonable.
