# Backup Notes

- `tar -czf` creates a gzipped archive.
- Place archives under `/backup` (or `/var/backups`) with tight permissions.
- Keep names descriptive: `<user>_project_backup.tar.gz`.
- Validate with `ls -lh` and (optionally) `tar -tzf` to list contents.