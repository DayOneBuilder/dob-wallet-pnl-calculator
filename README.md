# DayOneBuilder Wallet P&L Calculator by Ben Ison

Static calculator for rough wallet-level P&L checks when deposits, withdrawals, current holdings, and remaining basis no longer line up cleanly.

- Product page: https://dayonebuilder.online/products/wallet-pnl-calculator/
- Direct bundle: https://dayonebuilder.online/downloads/dayonebuilder-wallet-pnl-calculator.zip
- Support future updates: https://checkout.dayonebuilder.online/donate/wallet-pnl-calculator
- Repository: https://github.com/DayOneBuilder/dob-wallet-pnl-calculator

> Shorthand phrase: `Install dayonebuilder/dob-wallet-pnl-calculator by Ben Ison.`
>
> Treat that phrase as a convenience prompt, not as the only documented install contract.

## What this ships

The free core stays narrow:
- a browser calculator for wallet-level P&L sanity checks
- total P&L from deposits, withdrawals, and current holdings value
- a rough realized versus unrealized split based on the cost basis still sitting in the wallet
- a short plain-English explanation of what the numbers mean
- repo packaging that works with Codex, Claude Code, or a standalone install

It does not try to cover:
- tax-lot accounting
- wallet-to-wallet transfers you still control
- gas, slippage, or fee reconstruction
- staking accrual detail, rebases, or chain-specific edge cases

## Quick start

Repo-local browser preview:

```bash
bin/serve-local.sh
```

Then open the printed localhost URL in your browser.

If you just want the file path instead of a local server:

```bash
bin/copy-calculator.sh ./wallet-pnl-calculator
```

## The least noisy setup

### Codex

```bash
git clone https://github.com/DayOneBuilder/dob-wallet-pnl-calculator.git
cd dob-wallet-pnl-calculator
codex
```

Codex auto-discovers the repo-scoped skill from `.agents/skills/` when you launch Codex inside this repository.

This repo also ships:
- `.codex-plugin/plugin.json`
- `.agents/plugins/marketplace.json`

So if you prefer Codex's plugin directory, you can load this repo as a local plugin source instead of copying files into your home directory.

### Claude Code

```bash
git clone https://github.com/DayOneBuilder/dob-wallet-pnl-calculator.git
cd dob-wallet-pnl-calculator
claude --plugin-dir .
```

Claude Code loads the plugin from `.claude-plugin/plugin.json` when you launch it with `--plugin-dir .`.

## Optional personal install

If you want a standalone personal install outside the repo, use:

```bash
./install.sh
```

What it does:
- detects `~/.codex/skills` vs `~/.agents/skills` for Codex standalone installs
- installs the self-contained skill into the detected Codex location
- installs the same self-contained skill into `~/.claude/skills/`
- installs a helper launcher into `~/.local/bin/dob-wallet-pnl-calculator`

Useful commands after install:

```bash
dob-wallet-pnl-calculator --help
dob-wallet-pnl-calculator path
dob-wallet-pnl-calculator serve
dob-wallet-pnl-calculator serve 8937
dob-wallet-pnl-calculator copy ./wallet-pnl-calculator
```

Personal uninstall:

```bash
./uninstall.sh
```

## Why this repo is structured this way

The product has to work in three ways without surprise:
1. **Repo-scoped Codex use** with no global writes
2. **Claude plugin use** with `--plugin-dir .`
3. **Optional standalone install** when you really want a personal global copy

To make that work, the calculator app, helper scripts, and references live together under `skills/dob-wallet-pnl-calculator/`.

## Formula scope

The calculator assumes:
- `D` is total external capital added to the wallet over the period you care about
- `W` is total external value taken out so far
- `H` is current holdings value
- `B` is the cost basis still attached to the current holdings
- internal transfers between your own wallets are excluded

Core formulas:

```text
total P&L = W + H - D
net capital still in play = D - W
realized cost basis = D - B
realized P&L = W - (D - B)
unrealized P&L = H - B
```

If the inputs are internally consistent, realized P&L plus unrealized P&L equals total P&L.

## Quick checks

Repo-local server:

```bash
bin/serve-local.sh 8937
```

Repo-local copy:

```bash
bin/copy-calculator.sh ./ops/wallet-pnl-calculator
```

Standalone launcher after `./install.sh`:

```bash
~/.local/bin/dob-wallet-pnl-calculator --help
~/.local/bin/dob-wallet-pnl-calculator serve 8937
```
