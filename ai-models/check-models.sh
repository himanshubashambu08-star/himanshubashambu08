#!/usr/bin/env bash
# Checks every model ID in models.txt still exists on OpenRouter (model IDs change over time).
set -euo pipefail
cd "$(dirname "$0")"
curl -fsS https://openrouter.ai/api/v1/models | python3 -c '
import json,sys
ids={m["id"] for m in json.load(sys.stdin)["data"]}
bad=0
for l in open("models.txt"):
    if not l.strip() or l.startswith("#"): continue
    a,m=l.split()[:2]
    ok=m in ids; bad+=not ok
    print(("OK      " if ok else "MISSING ")+a.ljust(20)+m)
sys.exit(1 if bad else 0)'
