#!/usr/bin/env bash
set -euo pipefail

MARKER="THIS_IS_MY_AI_NVME.txt"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
NVME_ROOT=""

if [[ -f "$SCRIPT_DIR/$MARKER" ]]; then
    NVME_ROOT="$SCRIPT_DIR"
else
    for base in /media /mnt /run/media /Volumes; do
        if [[ -d "$base" ]]; then
            found="$(find "$base" -maxdepth 3 -name "$MARKER" -print -quit 2>/dev/null || true)"
            if [[ -n "$found" ]]; then
                NVME_ROOT="$(dirname "$found")"
                break
            fi
        fi
    done
fi

if [[ -z "$NVME_ROOT" ]]; then
    echo "[ERROR] Could not locate $MARKER in script directory or standard mount points." >&2
    exit 1
fi

cd "$NVME_ROOT"

BIN_PATH="$NVME_ROOT/my_ai/bin/my_ai_linux"
if [[ ! -f "$BIN_PATH" ]]; then
    echo "[ERROR] Binary not found: $BIN_PATH" >&2
    exit 1
fi

if [[ ! -x "$BIN_PATH" ]]; then
    chmod +x "$BIN_PATH"
fi

exec "$BIN_PATH" "$@"
