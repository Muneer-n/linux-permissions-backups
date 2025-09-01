#!/usr/bin/env bash
# Create secure project tree, set ownership and permissions
set -euo pipefail

usage() {
  cat <<USAGE
Usage:
  $0 (--plan|--apply) --user <username> [--project /home/devuser/project]

Defaults:
  --project /home/<user>/project

Examples:
  sudo $0 --apply --user devuser
USAGE
}

PLAN=false
APPLY=false
USER_NAME=""
PROJECT_PATH=""

while [[ $# -gt 0 ]]; do
  case "$1" in
    --plan) PLAN=true; shift;;
    --apply) APPLY=true; shift;;
    --user) USER_NAME="$2"; shift 2;;
    --project) PROJECT_PATH="$2"; shift 2;;
    -h|--help) usage; exit 0;;
    *) echo "[ERR] Unknown arg: $1"; usage; exit 1;;
  esac
done

if [[ -z "$USER_NAME" ]]; then echo "[ERR] --user is required"; usage; exit 1; fi
if [[ -z "$PROJECT_PATH" ]]; then PROJECT_PATH="/home/${USER_NAME}/project"; fi

if ! $PLAN && ! $APPLY; then echo "[ERR] must specify --plan or --apply"; usage; exit 1; fi

echo "[i] User: $USER_NAME"
echo "[i] Project path: $PROJECT_PATH"

if $PLAN; then
  cat <<PLAN
Plan:
- mkdir -p $PROJECT_PATH
- create files: code.py, config.ini
- chown -R ${USER_NAME}:${USER_NAME} $PROJECT_PATH
- chmod 700 $PROJECT_PATH
- chmod 600 $PROJECT_PATH/code.py $PROJECT_PATH/config.ini
PLAN
  exit 0
fi

if $APPLY; then
  echo "[+] Creating project structure"
  mkdir -p "$PROJECT_PATH"
  echo "Important code" | tee "${PROJECT_PATH}/code.py" >/dev/null
  echo "Configuration settings" | tee "${PROJECT_PATH}/config.ini" >/dev/null

  echo "[+] Setting ownership to ${USER_NAME}:${USER_NAME}"
  chown -R "${USER_NAME}:${USER_NAME}" "$PROJECT_PATH"

  echo "[+] Setting permissions (dir 700, files 600)"
  chmod 700 "$PROJECT_PATH"
  chmod 600 "${PROJECT_PATH}/code.py" "${PROJECT_PATH}/config.ini"

  echo "[✓] Setup complete"
fi