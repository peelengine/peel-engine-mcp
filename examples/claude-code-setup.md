# Connecting Claude Code, Cursor & Claude Desktop to Peel Engine MCP

Peel Engine runs a direct vendor Streamable HTTP MCP server at `https://peelengine.com/mcp` (protocol `2025-11-25`). No local stdio proxy or npm install is required.

## Claude Code CLI

Add the server anonymously (for discovery, search, comparison, and permanent open-access dossiers `postiz`, `indexsy`, `manifest`):

```bash
claude mcp add --transport http peel-engine https://peelengine.com/mcp
```

With an optional Starter member API key (generated in `https://peelengine.com/account/apikeys`):

```bash
claude mcp add --transport http peel-engine https://peelengine.com/mcp \
  --header "Authorization: Bearer ${PEEL_API_KEY}"
```

## Cursor (`.cursor/mcp.json`)

```json
{
  "mcpServers": {
    "peel-engine": {
      "url": "https://peelengine.com/mcp"
    }
  }
}
```

## Example Prompts

- `Use peel-engine to call list_reports(onlyFree=true), then inspect postiz and manifest with get_report.`
- `Use peel-engine compare_reports on ["gigradar", "aisdr"] and preserve the asOf snapshot dates and evidence grades in your summary.`
- `Check Indexsy's 30-day Stripe receipts vs MRR via peel-engine and explain why they cannot be subtracted directly.`
