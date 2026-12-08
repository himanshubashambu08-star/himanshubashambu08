#!/usr/bin/env bash
# Usage: ./claude-with.sh <alias> [claude args...]   e.g. ./claude-with.sh qwen3-coder
# Needs start-proxy.sh running in another terminal.
set -euo pipefail
MODEL="${1:?Usage: $0 <alias>  (aliases are listed in models.txt)}"; shift
export ANTHROPIC_BASE_URL="http://localhost:${PORT:-4000}"
export ANTHROPIC_AUTH_TOKEN="${LITELLM_MASTER_KEY:-sk-local-claude}"
export ANTHROPIC_MODEL="$MODEL"
export ANTHROPIC_DEFAULT_OPUS_MODEL="$MODEL" ANTHROPIC_DEFAULT_SONNET_MODEL="$MODEL"
export ANTHROPIC_DEFAULT_HAIKU_MODEL="${FAST_MODEL:-gpt-oss-20b}"   # used for small background tasks
exec claude --model "$MODEL" "$@"
