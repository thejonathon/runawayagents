---
description: General coding, testing, and security conventions for RunawayAgents (Python + TypeScript).
---

# Project Conventions

1. **No Hardcoded Secrets**: Never commit credentials, tokens, or `.env` files. Reference environment variables via `os.environ` (Python) or `process.env` (Node/TS).
2. **Idempotent Setup**: Any setup or build scripts in `scripts/` or `.agents/environment.json` must be safe to run multiple times without failing.
3. **Small, Focused Changes**: Keep modules focused and add unit tests for new agent tools, workflows, or API handlers.
4. **Documentation**: Update `README.md` when adding new services, CLI commands, or required environment variables.
