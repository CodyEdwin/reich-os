# AGENTS — reich-os

Binding instructions for anyone changing the ReichArch system tools.

## Scope

This repo owns the OS glue: provisioning, services, snapshots, session
bootstrap, and the rootfs builder. The Android app, shell and AUR helper are
separate repositories.

## Hard rules

1. **Never `rm -rf` a directory that may contain mount points.** Unmount
   children first and verify with `mount`; prefer `--one-file-system`.
2. **Never mount/umount/nsenter Android's global `/dev`, `/dev/pts`, or
   `/dev/binderfs`.** Private tmpfs `/dev` roots for builds are fine; global
   device surgery previously required reboots.
3. Scripts must be **idempotent** and safe to re-run (`|| true` where a step is
   optional is fine, but do not hide real errors).
4. **POSIX-ish shell** for `session.sh`/`reich`; bash where already used.
   Keep a chroot `PATH` exported explicitly.
5. **Comment the why**, especially mount ordering, Android quirks, and pacman
   flags.
6. Update `CHANGELOG.md` for behaviour changes; keep `README.md` in sync.

## Structure

```
bin/reich-firstboot     branding + package provisioning
bin/reich-services      sshd/crond supervisor + watchdog
bin/reich-snapshot      /etc snapshots, home backups, auto mode
bin/reich               user helper
bin/reich-init          bootstrap chroot preparation
lib/session.sh          per-session mounts + user drop
lib/profile.sh          login banner + aliases
scripts/build-rootfs.sh device-side reproducible build
tests/syntax.sh         shell syntax gate
```

## History

- 0.1.0 — extracted from ReichArch; includes the service watchdog, snapshots,
  home backups, status/doctor, weekly AUR refresh cron, locale/timezone, and the
  rootfs builder.

## Roadmap

- Service dependency ordering and crash backoff.
- Home backup rotation policy beyond 3 copies.
- Verified, signed rootfs images.
- Optionally hand service management to a real init if the platform ever allows it.

## Release

Bump nothing in scripts; tag `vX.Y.Z` after CHANGELOG. Sync the vendored copies
in `ReichArch/app/src/main/assets/bootstrap/` and `ReichArch/scripts/`.

## Language policy

- **JVM/Android code: Java only. Never Kotlin.**
