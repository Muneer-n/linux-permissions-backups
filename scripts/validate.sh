#!/usr/bin/env bash
set -euo pipefail

USER_NAME=""
PROJECT_PATH=""
while [[ $# -gt 0 ]]; do
  case "$1" in
    --user) USER_NAME="$2"; shift 2;;
    --project) PROJECT_PATH="$2"; shift 2;;
    -h|--help) echo "Usage: $0 --user <username> [--project PATH]"; exit 0;;
    *) echo "[ERR] Unknown arg: $1"; exit 1;;
  esac
done

if [[ -z "$USER_NAME" ]]; then echo "[ERR] --user is required"; exit 1; fi
if [[ -z "$PROJECT_PATH" ]]; then PROJECT_PATH="/home/${USER_NAME}/project"; fi

echo "[+] Filesystem usage (df -h)"
df -h | head -n 20

echo
echo "[+] Project usage (du -sh)"
du -sh "$PROJECT_PATH" || true

echo
echo "[+] Permissions check"
ls -ld "$PROJECT_PATH"
ls -l "$PROJECT_PATH"