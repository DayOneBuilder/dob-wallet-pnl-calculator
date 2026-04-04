Wallet P&L Calculator formula scope

Inputs:
- total deposits or capital added `D`
- total withdrawals or value taken out `W`
- current holdings value `H`
- current holdings cost basis `B`

Assumptions:
- `D` captures the basis that entered the wallet for the period you care about
- `W` captures value already removed from the wallet
- `B` is the basis still attached to the open position
- transfers between your own wallets are excluded instead of counted as deposits or withdrawals

Core outputs:
- total P&L: `W + H - D`
- net capital still in play: `D - W`
- realized cost basis: `D - B`
- realized P&L: `W - (D - B)`
- unrealized P&L: `H - B`
- total return percent: `(total P&L / D) * 100` when `D > 0`

Interpretation:
- realized P&L plus unrealized P&L equals total P&L when the input basis estimate is consistent
- if `B > D`, the inputs are internally inconsistent for this model
- the tool is meant for fast wallet sanity checks before deeper spreadsheet or tax software work
