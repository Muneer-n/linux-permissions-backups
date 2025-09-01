#!/usr/bin/env bash
# Archive and compress the project into /backup/devuser_project_backup.tar.gz
set -euo pipefail

usage() {
  cat <<USAGE
Usage:
  sudo $0 --user <username> [--project PATH] [--backup-dir /backup]
USAGE
}

USER_NAME=""
PROJECT_PATH=""
BACKUP_DIR="/backup"

while [[ $# -gt 0 ]]; do
  case "$1" in
    --user) USER_NAME="$2"; shift 2;;
    --project) PROJECT_PATH="$2"; shift 2;;
    --backup-dir) BACKUP_DIR="$2"; shift 2;;
    -h|--help) usage; exit 0;;
    *) echo "[ERR] Unknown arg: $1"; usage; exit 1;;
  esac
done

if [[ -z "$USER_NAME" ]]; then echo "[ERR] --user is required"; usage; exit 1; fi
if [[ -z "$PROJECT_PATH" ]]; then PROJECT_PATH="/home/${USER_NAME}/project"; fi

mkdir -p "$BACKUP_DIR"
ARCHIVE="${BACKUP_DIR}/${USER_NAME}_project_backup.tar.gz"

echo "[+] Archiving $PROJECT_PATH -> $ARCHIVE"
tar -czf "$ARCHIVE" -C "$(dirname "$PROJECT_PATH")" "$(basename "$PROJECT_PATH")"

echo "[✓] Archive ready:"
ls -lh "$ARCHIVE"