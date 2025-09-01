# Linux Permissions & Backups (Practical Ops Workflow)

A focused, recruiter-friendly repo that shows how I set **ownership & permissions** correctly, verify disk usage, and **archive/compress** project data safely.

## Scenario
Create a secure project tree at `/home/devuser/project` with:
- `code.py` (content: "Important code")
- `config.ini` (content: "Configuration settings")
- Ownership: `devuser:devuser` (recursively)
- Permissions: `project` dir `700`; files `600`
- Disk usage checks: `df -h` (filesystem) and `du -sh /home/devuser/project`
- Archive to `/backup/devuser_project_backup.tar.gz` and show size (`ls -lh`)

## Quickstart
```bash
# 1) Dry-run plan
bash scripts/setup_project.sh --plan --user devuser

# 2) Apply setup (creates folder, sets ownership/permissions)
sudo bash scripts/setup_project.sh --apply --user devuser

# 3) Create compressed archive
sudo bash scripts/archive_project.sh --user devuser

# 4) Validate sizes and permissions
bash scripts/validate.sh --user devuser
```

## Layout
```
linux-permissions-backups/
├─ scripts/
│  ├─ setup_project.sh
│  ├─ archive_project.sh
│  ├─ validate.sh
│  └─ cleanup.sh
├─ docs/
│  ├─ permissions_model.md
│  └─ backup_notes.md
├─ LICENSE
└─ .gitignore
```