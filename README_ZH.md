[English](README.md) | [简体中文](README_ZH.md)

# 期权一键市价买卖控制台（瞬衡 SPX Trader 1.0.0）

<img src="assets/light.png" width="96" alt="icon">

面向**日内期权交易**的 Windows 桌面控制台，通过**盈透证券（IBKR）**一键发送**市价单**，支持 SPX / QQQ / SPY 期权。

> **关于本仓库**
> 本工具是 **PyInstaller 编译打包的 Windows 桌面程序**，原作者未公开 Python 源码。
> 本仓库只存放说明文档、启动脚本、许可文件和图标。
> **完整安装包（含 `.exe` 与运行库）请到 [GitHub Releases](https://github.com/gongxy810/spx-options-oneclick-trader/releases) 下载。**

---

## ⚠️ 实盘交易风险提示

- 本工具会在**实盘账户**中发出**真实的期权市价单**，**仅支持实盘**，没有模拟盘模式。
- 市价单按市场当时可成交的价格成交，期权（尤其 0DTE）买卖价差可能很大，滑点也可能很大。
- 使用前请务必自行核实所选账户、IB Gateway 的连接与设置，以及仓位上限是否符合预期。
- 关闭窗口**不会撤销**券商已经接受的委托。
- 切勿泄露券商凭证。本软件按“现状”提供，不作任何担保，交易盈亏由使用者自行承担。

---

## 核心功能

| 模块 | 说明 |
|---|---|
| 券商连接 | 连接本机 **IB Gateway**：`127.0.0.1:4001`，需要其他端口时用 `--port` 启动。**仅实盘**，**不保存券商密码**。正式下单前须在 Gateway 中关闭 Read-Only API。 |
| 交易品种 | `SPX`（默认）、`QQQ`、`SPY` |
| 期权链 | 最多显示 **5 档**行权价，可选红色 put / 绿色 call 和到期日。可按品种设置**权利金上限（Ask ≤ 上限）**来决定显示哪些行权价，例如 `5.00` 表示每张 500 美元，`0` 表示不限。上限只用于筛选，买入仍是市价单。 |
| 买入 | 点绿色“买put / 买call”，按所选张数发出**市价买单**。 |
| 卖出 | 每点一次红色“卖”，发出 **1 张市价卖单**。 |
| 风控上限 | **单笔最多 5 张**；**SPX + QQQ + SPY 合计持仓最多 20 张**。 |
| 持仓 | 接收实时持仓推送，并在后台**每 3 秒**核对一次，可在 `settings.json` 中用 `position_check_interval` 调整（1–60 秒）。持仓区**只显示 SPX / SPY / QQQ 的期权持仓**。 |
| 盈亏 | 估算盈亏：多头按 Bid、空头按 Ask，结合 IBKR 平均成本计算，不含平仓手续费。当日期权总盈亏按 **USD** 汇总，显示币种跟随实际账户。 |
| 安全锁 | 报价失效、断线或账户未同步时禁止开仓，黄色/红色提示条会说明原因。重连只重新同步，不会重发订单。 |
| 记录 | 订单历史持久保存，按账户和合约 `conId` 区分。“订单 / 延迟”面板显示委托状态、耗时、日志和撤单按钮。 |
| 界面 | 可缩放 90%–125%（`Ctrl +` / `Ctrl -` / `Ctrl 0`）。 |

本地数据存放在 `%LOCALAPPDATA%\SPXQuickTrader\live`。

---

## 环境与启动

1. 使用 Windows 10/11（x64）。
2. 安装 **IB Gateway** 并登录**实盘**账户，API 端口默认 `4001`，并关闭 Read-Only API。
3. 从 [Releases](https://github.com/gongxy810/spx-options-oneclick-trader/releases) 下载并解压 `瞬衡 SPX Trader-1.0.0.zip`，`.exe` 要与 `_internal/` 文件夹放在一起。
4. 双击 `瞬衡 SPX Trader.exe` 启动，也可以运行 `launch.cmd`（它以 `--live` 参数启动程序）。
5. 在弹出的窗口中**明确选择实盘账户**，然后选择品种、张数、方向和到期日。

不需要配置任何密钥或配置文件。程序只连接本机 Gateway，凭证只保存在 IB Gateway 中。

原版使用说明见 [`使用说明.txt`](使用说明.txt)。

## 仓库结构

```
.
├── README.md / README_ZH.md
├── 使用说明.txt          # 原版使用说明
├── launch.cmd            # 备用启动器（以 --live 启动 exe）
├── IBKR-LICENSE.txt      # 随发布包附带的许可文件（GPL v3 文本）
└── assets/light.ico, light.png
```

## 出处声明

- **原作者**：Alpha夜航社 群成员「时间的重刑犯」，首发于 `#学习资料` 帖子《期权一键市价买卖控制台》（2026/11/25 16:19）。
- **整理归档**：`yy`（[gongxy810](https://github.com/gongxy810)），并补充中英双语文档。

软件版权归原作者所有。
