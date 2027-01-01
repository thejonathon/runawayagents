# RunawayAgents

Multi-language AI agent project (Python + Node.js/TypeScript) configured for **Google Antigravity** (both local Windows Antigravity IDE and remote cloud environments).

## Repository Structure

- `GEMINI.md` — Root Antigravity project instructions loaded automatically by the IDE and cloud agents.
- `.agents/rules/` — Project-scoped Antigravity rules.
- `.agents/skills/` — Project-scoped Antigravity skills.
- `.agents/environment.json` — Automated dependency setup for remote Antigravity cloud environments.
- `scripts/setup-local-antigravity.ps1` — Windows PowerShell helper to configure local MCP servers (`%USERPROFILE%\.gemini\config\mcp_config.json`) and verify local prerequisites.

## Local Windows Antigravity IDE Setup

1. **Sign in**: Open **Antigravity IDE** and sign in with your personal Google account (`thejonathontaylor@gmail.com`).
   > Note: The standalone Antigravity IDE supports personal Google Accounts.
2. **Clone & Open**:
   ```powershell
   git clone https://github.com/thejonathon/runawayagents.git
   ```
   Open the `runawayagents` folder in Antigravity IDE.
3. **Configure Local MCP Servers & Check Tools**:
   ```powershell
   powershell -ExecutionPolicy Bypass -File .\scripts\setup-local-antigravity.ps1
   ```
4. **Enable Plugins**: In Antigravity IDE, open **Plugins** (or **... > MCP Servers** in the editor side panel) and enable/authenticate:
   - GitHub, Google Cloud, Firebase
   - Google Workspace (Drive, Docs, Sheets, Gmail, Calendar)
   - Superpowers & Google Antigravity SDK
   - Chrome DevTools MCP (configured automatically by `setup-local-antigravity.ps1`)
