#!/usr/bin/env bash
# Starts a local LiteLLM proxy on :4000 that speaks Claude Code's API and forwards to OpenRouter.
set -euo pipefail
cd "$(dirname "$0")"
: "${OPENROUTER_API_KEY:?Set OPENROUTER_API_KEY first (get one at https://openrouter.ai/keys)}"
export LITELLM_MASTER_KEY="${LITELLM_MASTER_KEY:-sk-local-claude}"
command -v litellm >/dev/null || pip install 'litellm[proxy]'
exec litellm --config litellm-config.yaml --port "${PORT:-4000}"
