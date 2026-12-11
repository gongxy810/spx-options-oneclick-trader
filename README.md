[English](README.md) | [简体中文](README_ZH.md)

# SPX Options One-Click Market Trader (瞬衡 SPX Trader 1.0.0)

<img src="assets/light.png" width="96" alt="icon">

A Windows desktop console for **intraday options trading** that sends one-click **market orders** through **Interactive Brokers (IBKR)**. It supports SPX, QQQ and SPY options.

> **About this repository**
> The tool is a **Windows desktop app compiled and packaged with PyInstaller**. No Python source code was published.
> This repository holds only the documentation, the launcher script, the license file and the icons.
> **Download the full app (including the `.exe` and runtime libraries) from [GitHub Releases](https://github.com/gongxy810/spx-options-oneclick-trader/releases).**

---

## ⚠️ Live Trading Risk Warning

- This tool places **real options market orders in a live brokerage account**. It is **live trading only** and has no paper-trading mode.
- A market order fills at whatever price the market offers. Option bid/ask spreads can be wide, especially for 0DTE contracts, so slippage can be large.
- Before you use it, check for yourself that the selected account, the IB Gateway connection and settings, and the position limits are what you expect.
- Closing the window **does not cancel** orders the broker has already accepted.
- Never share your broker credentials. This software is provided "as is" with no warranty, and you alone are responsible for any trading losses.

---

## Features

| Area | What it does |
|---|---|
| Broker connection | Connects to a local **IB Gateway** at `127.0.0.1:4001`. To use another port, start it with `--port`. It is **live only** and does **not** store your broker password. To place trades, turn off *Read-Only API* in Gateway. |
| Underlyings | `SPX` (default), `QQQ`, `SPY` |
| Option chain | Shows up to **5 strikes**. You choose put (red) or call (green) and the expiry. A per-symbol **premium cap (Ask ≤ cap)** controls which strikes appear. For example, `5.00` means $500 per contract and `0` means no cap. The cap only filters the list; the buy itself is still a market order. |
| Buy | A green **Buy put / Buy call** button sends a **market order** for the chosen quantity. |
| Sell | A red **Sell** button sends a **1-contract market sell** each time you click it. |
| Limits | **Max 5 contracts per order**, and **max 20 contracts in total across SPX + QQQ + SPY**. |
| Positions | Receives live position updates and checks them in the background **every 3 seconds**. Change this with `position_check_interval` in `settings.json` (1–60 s). The panel shows only **SPX / SPY / QQQ option** positions. |
| P&L | Estimated P&L uses the Bid for long positions and the Ask for short positions against IBKR's average cost. It does not include closing commissions. Daily options P&L is totalled in **USD**. The currency shown follows your actual account. |
| Safety interlocks | Opening a position is blocked when a quote is stale, the connection drops or the account is not synced. A yellow or red banner explains why. Reconnecting re-syncs data but never resends orders. |
| Records | Order history is kept and grouped by account and contract `conId`. An Orders / Latency panel shows order status, timing, logs and cancel buttons. |
| UI | Zoom from 90% to 125% (`Ctrl +`, `Ctrl -`, `Ctrl 0`). |

Local data is stored in `%LOCALAPPDATA%\SPXQuickTrader\live`.

---

## Requirements and Getting Started

1. Use Windows 10 or 11 (x64).
2. Install **IB Gateway** and log in to your **live** account. The API port is `4001` by default. Turn off *Read-Only API*.
3. Download and unzip `瞬衡 SPX Trader-1.0.0.zip` from [Releases](https://github.com/gongxy810/spx-options-oneclick-trader/releases). Keep the `.exe` and the `_internal/` folder together.
4. Run `瞬衡 SPX Trader.exe`. You can also use `launch.cmd`, which starts it with `--live`.
5. **Explicitly select the live account** in the dialog that appears. Then choose the symbol, quantity, direction and expiry.

There are no secrets or configuration files to set up. The app connects only to the local Gateway, and your credentials stay inside IB Gateway.

The original Chinese user guide is in [`使用说明.txt`](使用说明.txt).

## Repository Layout

```
.
├── README.md / README_ZH.md
├── 使用说明.txt          # original user guide (Chinese)
├── launch.cmd            # backup launcher (runs the exe with --live)
├── IBKR-LICENSE.txt      # license file shipped with the release (GPL v3 text)
└── assets/light.ico, light.png
```

## Credits

- **Original author:** 「时间的重刑犯」, a member of the **Alpha夜航社** community. First shared in the `#学习资料` channel post *《期权一键市价买卖控制台》* (2026/11/25 16:19).
- **Archived by:** `yy` ([gongxy810](https://github.com/gongxy810)), who also wrote the bilingual documentation.

All rights to the software belong to the original author.
