# RunawayAgents — Project Instructions

This repository is a multi-language AI agent project (Python + Node.js/TypeScript) configured for Google Antigravity.

## Core Conventions

- **Python**: Use Python 3.12+ with a virtual environment (`.venv`) or `uv`/`pip` for dependency management. Keep dependencies pinned in `pyproject.toml` or `requirements.txt`.
- **Node.js / TypeScript**: Use Node.js 22+ with TypeScript strict mode. Keep dependencies in `package.json`.
- **Secrets**: Never commit `.env` files, API keys, service-account JSONs, or OAuth tokens. Use `.env.example` for documenting required variable names.
- **Verification**: Run tests, typechecks, and linters before committing or opening a pull request.
- **Antigravity Customizations**:
  - Project rules live in `GEMINI.md` and `.agents/rules/*.md`.
  - Project skills live in `.agents/skills/<skill-name>/SKILL.md`.
  - Remote cloud environment setup lives in `.agents/environment.json`.
