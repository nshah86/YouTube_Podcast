#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
command -v uv >/dev/null || curl -LsSf https://astral.sh/uv/install.sh | sh
[ -f .env.example ] && [ ! -f .env ] && cp .env.example .env && echo ">> fill .env"
[ -f package.json ] && npm install
[ -f frontend/package.json ] && (cd frontend && npm install)
[ -f requirements.txt ] && uv pip install -r requirements.txt || true
[ -f backend/requirements.txt ] && uv pip install -r backend/requirements.txt || true
echo "BMAD installed (.claude/skills). Say 'bmad setup' in your AI coding tool. Run: see README."
