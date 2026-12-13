# Changelog — reich-os

## 0.1.0 — 2026-12-13

- Extracted the ReichArch system tools into their own repository.
- `reich-services`: sshd + crond supervisor, 30s watchdog, log rotation.
- `reich-firstboot`: branding, pacman quirks, packages, locale, cron jobs.
- `reich-snapshot`: `/etc` rollback points, automatic daily snapshots, home
  backups with restore.
- `reich` helper: status, doctor, upgrade, backup, services, AUR and shell
  entry points.
- `session.sh`: mounts, timezone/DNS from Android, suid doas, user drop.
- `build-rootfs.sh`: reproducible rootfs build (base/full/resume/opencode).
