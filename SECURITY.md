# Security Policy

## Scope & Zero-Secrets Principle

This public repository (`peelengine/peel-engine-mcp`) contains **integration documentation, Official MCP Registry metadata (`server.json`), and runnable client examples only**.

- Never commit API keys, Bearer tokens, session cookies, private keys, or subscriber data to this repository.
- Peel Engine's live MCP endpoint (`https://peelengine.com/mcp`) enforces server-side entitlement checks and rate limits on every call. Unauthorized requests to paid dossiers return only the permanent public layer and never leak locked chapters.

## Reporting a Vulnerability

If you discover a security issue, authentication bypass, or data-exposure bug on `peelengine.com` or `https://peelengine.com/mcp`, please report it privately to:

- **Email**: `contact@peelengine.com`
- **Subject**: `[Security] Peel Engine MCP — <short summary>`

Please include reproduction steps, affected endpoint/tool name, and observed vs. expected behavior without disclosing live credentials. We aim to acknowledge reports within 48 hours.
