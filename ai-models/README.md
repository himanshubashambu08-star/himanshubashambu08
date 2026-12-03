# Open-source models in Claude Code (via OpenRouter)

Runs a local [LiteLLM](https://docs.litellm.ai) proxy that accepts Claude Code's requests and forwards them to models hosted on [OpenRouter](https://openrouter.ai). Nothing large is downloaded.

## Setup (on your own computer)
```bash
export OPENROUTER_API_KEY=sk-or-...     # https://openrouter.ai/keys
./check-models.sh                       # optional: confirm every model ID still exists
./start-proxy.sh                        # terminal 1, leave running (installs litellm if missing)
./claude-with.sh qwen3-coder            # terminal 2, starts Claude Code on that model
```

## Models
See `models.txt` for the list (alias, OpenRouter ID, description). To add or change a model, edit `models.txt` and regenerate `litellm-config.yaml`, or edit the YAML directly.

| Best for coding agents | Alias |
|---|---|
| Qwen3-Coder 480B | `qwen3-coder` |
| GLM-4.6 | `glm-4.6` |
| Kimi K2 | `kimi-k2` |
| DeepSeek V3.1 | `deepseek-v3.1` |
| gpt-oss 120B | `gpt-oss-120b` |
| MiniMax M2 | `minimax-m2` |

Also included: qwen3-coder-30b, glm-4.5-air, deepseek-r1, gpt-oss-20b, devstral, qwen3-235b, llama-4-maverick, llama-3.3-70b, gemma-3-27b, mistral-small, phi-4.

**Amazon:** OpenRouter has no model called "Amazon Ergo". The Amazon Nova models (`amazon-nova-pro`, `amazon-nova-lite`, `amazon-nova-micro`) are included as the closest match. They are **not** open source.

## Notes
- Small models (Gemma, Phi-4, Llama 3.3, Nova Micro) often struggle with Claude Code's tool calling. Use the coding-agent models above for real work.
- `FAST_MODEL` (default `gpt-oss-20b`) handles Claude Code's small background tasks.
- OpenRouter bills per token. Check prices on each model's page.
