---
name: dev-workflow
description: Standard development, environment check, and verification workflow for RunawayAgents (Python + Node.js/TypeScript).
---

# RunawayAgents Development Workflow

Use this workflow when setting up, building, or verifying changes in `thejonathon/runawayagents`.

## 1. Environment Check

- Verify Python (`python3 --version`) and Node.js (`node --version`).
- Install Python dependencies if `pyproject.toml` or `requirements.txt` exists.
- Install Node.js dependencies if `package.json` exists.

## 2. Verification Before Completion

- Run Python tests (`pytest` if configured) and linters/typecheckers.
- Run Node.js/TypeScript checks (`npm test`, `npm run build`, or `tsc --noEmit` if configured).
- Confirm `git status` shows no unintended `.env` or secret files before committing.
