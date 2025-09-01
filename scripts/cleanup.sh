#!/usr/bin/env bash
set -euo pipefail

USER_NAME=""
PROJECT_PATH=""
BACKUP_DIR="/backup"

while [[ $# -gt 0 ]]; do
  case "$1" in
    --user) USER_NAME="$2"; shift 2;;
    --project) PROJECT_PATH="$2"; shift 2;;
    --backup-dir) BACKUP_DIR="$2"; shift 2;;
    -h|--help) echo "Usage: $0 --user <username> [--project PATH] [--backup-dir /backup]"; exit 0;;
    *) echo "[ERR] Unknown arg: $1"; exit 1;;
  esac
done

if [[ -z "$USER_NAME" ]]; then echo "[ERR] --user is required"; exit 1; fi
if [[ -z "$PROJECT_PATH" ]]; then PROJECT_PATH="/home/${USER_NAME}/project"; fi

echo "[!] Removing project at $PROJECT_PATH (if present)"
rm -rf "$PROJECT_PATH" || true

echo "[!] Removing archive(s) at $BACKUP_DIR/${USER_NAME}_project_backup.tar.gz (if present)"
rm -f "$BACKUP_DIR/${USER_NAME}_project_backup.tar.gz" || true

echo "[✓] Cleanup complete"