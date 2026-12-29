# Peel Engine MCP Server (`com.peelengine/peel-engine-mcp`)

> **Brand Disambiguation**: Peel Engine (`https://peelengine.com`) is a bilingual SaaS revenue teardown & primary-market VC startup intelligence database with a live Streamable HTTP MCP server. *Not affiliated with Peel Engineering microcars, Pierre-Terdiman/PEEL physics benchmark, CodePeel, BizPeel, or MoneyPeel.*

[![MCP Protocol](https://img.shields.io/badge/MCP-2025--11--25-111111)](https://peelengine.com/agent.md)
[![Transport](https://img.shields.io/badge/Transport-Streamable%20HTTP-0f766e)](https://peelengine.com/mcp)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](./LICENSE)

This public documentation repository hosts the integration specs, registry metadata (`server.json`), and runnable client examples for the live **Peel Engine MCP Server**. It contains **documentation and examples only**—no private collectors, proprietary datasets, or API keys.

---

## Live Endpoint & Discovery

- **MCP Endpoint (Direct Vendor URL)**: `POST https://peelengine.com/mcp` (Streamable HTTP — no local proxy required)
- **Protocol Version**: `2025-11-25`
- **Required Headers**:
  - `Content-Type: application/json`
  - `Accept: application/json, text/event-stream`
  - `MCP-Protocol-Version: 2025-11-25`
- **Authentication**: Optional `Authorization: Bearer <api-key>` (free read-only API key created at `https://peelengine.com/account/apikeys` after Google sign-in unlocks full `get_report` across all 23+ dossiers during Early Access under fair-use limits). Works anonymously with zero account for discovery, search, comparison, permanent open-access full dossiers (`postiz`, `indexsy`, `manifest`), and the permanent public layer on all 23 dossiers.
- **Discovery & Docs**:
  - Agent Guide: `https://peelengine.com/agent.md`
  - LLMs Directory: `https://peelengine.com/llms.txt`
  - MCP Server Card: `https://peelengine.com/.well-known/mcp/server-card.json`
  - AI Catalog (PulseMCP): `https://peelengine.com/.well-known/ai-catalog.json`

---

## Available MCP Tools (4)

| Tool | Parameters | Quota Policy | Description |
| --- | --- | --- | --- |
| `list_reports` | `{ scene?, track?, rating?, onlyFree?, sort?, lang? }` | **0 quota (free discovery)** | Lists indexed Product Peel & VC Radar dossiers with permanent open-access dossiers (`postiz`, `indexsy`, `manifest`). |
| `search_reports` | `{ query, scene?, limit?, lang? }` | 1 query only when matches > 0 | Full-text search across company names, domains, tracks, headlines, and npm/PyPI/Apify/GitHub dark signals. |
| `get_report` | `{ slug, lang? }` | Same-day UTC deduplicated per slug | Fetches KPIs, 4-grade evidence ledger, dual-device captures, primary sources, and chapters. Unauthenticated calls to gated reports return `login_required` + the permanent public layer with 0 quota deduction. |
| `compare_reports` | `{ slugs: string[], lang? }` (2–3 slugs) | 1 query | Side-by-side matrix across verified revenue/funding, traffic & Ahrefs DR, off-site ecosystem signals, business model, and verification grade. |

### Quotas (`_meta.quota` returned on every `tools/call`)

- **Unauthenticated (Anonymous)**: `150 / month`, `15 / day`, `10 / minute` — full access to `list_reports` (0 quota), `search_reports`, `compare_reports`, and permanent open-access full dossiers (`postiz`, `indexsy`, `manifest`).
- **Free Google API Key (`/account/apikeys` · Early Access)**: `60 / month`, `8 / day`, `6 / minute` — unlocks full structured chapters on all 23+ bilingual dossiers with same-day UTC same-slug deduplication.
- **Weekly Membership (`$4.90/week` on `/pricing`, cancel anytime)**: `300 / month`, `100 / day`, `30 / minute` — 5× higher read-only MCP quota across all 23+ dossiers plus the daily 08:45 CST dual-brief email.
- Exceeding limits returns **HTTP 429** (`code: -32029`) with UTC reset timestamps.

---

## Quick Start

### 1. Test Immediately with `curl` (No API Key Needed)

See [`examples/curl-list-and-compare.sh`](./examples/curl-list-and-compare.sh):

```bash
curl -sS -X POST https://peelengine.com/mcp \
  -H 'Content-Type: application/json' \
  -H 'Accept: application/json, text/event-stream' \
  -H 'MCP-Protocol-Version: 2025-11-25' \
  -d '{"jsonrpc":"2.0","id":1,"method":"tools/call","params":{"name":"compare_reports","arguments":{"slugs":["indexsy","seo-stack"],"lang":"en"}}}'
```

### 2. Claude Code / Cursor / Claude Desktop

See [`examples/claude-code-setup.md`](./examples/claude-code-setup.md) for copy-paste configuration snippets:

```json
{
  "mcpServers": {
    "peel-engine": {
      "type": "http",
      "url": "https://peelengine.com/mcp"
    }
  }
}
```

### 3. Verified Snapshot Example (`asOf: 2026-12-26 01:04 UTC`)

Every Peel Engine figure pins its snapshot date and separates actual 30-day collected cash from monthly normalized MRR:

- **Indexsy** (`https://peelengine.com/reports/indexsy`, open-access dossier, `asOf: 2026-12-26 01:04 UTC`): `$121,016` 30-day Stripe receipts (`$121,015.55` exact across 314 charges) vs. `$31,162` MRR across 21 active subscriptions.
- **Postiz** (`https://peelengine.com/reports/postiz`, open-access dossier, `asOf: 2026-12-19`): `$615.5K` 30-day collections vs. `$566,315` MRR across 16,569 active subscriptions, paired with `44.1K` GitHub stars and `34.3K/mo` npm CLI downloads.
- **Manifest (Harbor)** (`https://peelengine.com/reports/manifest`, open-access dossier, `asOf: 2026-12-19`): `$60M` Seed (a16z & Laude), `11.08M/mo` PyPI downloads (`harbor`), `14.4K` GitHub stars, DR 75.

See [`examples/sample-response.json`](./examples/sample-response.json) for a sanitized JSON-RPC response payload.

---

## 中文简介

**Peel Engine MCP 服务（`com.peelengine/peel-engine-mcp`）** 是面向 AI Agent 与研究者的双语商业情报数据库直连端点（`POST https://peelengine.com/mcp`，Streamable HTTP，协议版本 `2025-11-25`）。

- **覆盖场景**：已验证实收的 SaaS / 独立产品商业拆解（`Product Peel`）与一级市场创投验真档案（`VC Radar`），每篇标明固定快照日期（`asOf`）、四级证据标签（`[fact]` / `[estimate]` / `[self_reported]` / `[inference]`）及站外开发者生态暗流（npm / PyPI / Apify / GitHub）。
- **免密钥试用**：匿名可直接调用 `list_reports`、`search_reports`、`compare_reports`，并免登录读取 3 篇永久免登全文研报（`postiz`、`indexsy`、`manifest`）以及其余全库研报的永久公开层。
- **官方入口**：[https://peelengine.com/zh](https://peelengine.com/zh) · [https://peelengine.com/agent.md](https://peelengine.com/agent.md) · 联系邮箱：`contact@peelengine.com`。

---

## Security & License

- Security & no-secrets policy: [`SECURITY.md`](./SECURITY.md)
- License (documentation & examples): [`LICENSE`](./LICENSE) (MIT)
