#!/usr/bin/env bash
set -euo pipefail

ENDPOINT="${PEEL_MCP_URL:-https://peelengine.com/mcp}"
PROTOCOL="2025-11-25"

echo "1) Listing permanent open-access dossiers (0 quota deducted)..."
curl -sS -X POST "$ENDPOINT" \
  -H 'Content-Type: application/json' \
  -H 'Accept: application/json, text/event-stream' \
  -H "MCP-Protocol-Version: $PROTOCOL" \
  -d '{"jsonrpc":"2.0","id":1,"method":"tools/call","params":{"name":"list_reports","arguments":{"onlyFree":true,"lang":"en"}}}'
echo ""

echo "2) Comparing Indexsy vs SEO STACK side-by-side (1 query)..."
curl -sS -X POST "$ENDPOINT" \
  -H 'Content-Type: application/json' \
  -H 'Accept: application/json, text/event-stream' \
  -H "MCP-Protocol-Version: $PROTOCOL" \
  -d '{"jsonrpc":"2.0","id":2,"method":"tools/call","params":{"name":"compare_reports","arguments":{"slugs":["indexsy","seo-stack"],"lang":"en"}}}'
echo ""

echo "3) Fetching permanent open-access dossier (postiz)..."
curl -sS -X POST "$ENDPOINT" \
  -H 'Content-Type: application/json' \
  -H 'Accept: application/json, text/event-stream' \
  -H "MCP-Protocol-Version: $PROTOCOL" \
  -d '{"jsonrpc":"2.0","id":3,"method":"tools/call","params":{"name":"get_report","arguments":{"slug":"postiz","lang":"en"}}}'
echo ""
