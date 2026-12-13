# reich-os

The small system tools that turn an Arch Linux ARM chroot into ReichArch:
services, provisioning, snapshots, session bootstrap, and the rootfs builder.

| Tool | Purpose |
| --- | --- |
| `reich-firstboot` | branding, pacman quirks, curated packages, locale, cron jobs |
| `reich-services` | no-systemd supervisor: sshd, crond, 30s watchdog, log rotation |
| `reich-snapshot` | `/etc` rollback points + `/home/reich` backups, auto/daily mode |
| `reich` | user-facing helper (`status`, `doctor`, `upgrade`, `backup`, `aur`, `sh`, …) |
| `reich-init` | chroot preparation used by the app bootstrap |
| `session.sh` | runtime mounts, timezone/DNS inheritance, suid doas, user drop |
| `profile.sh` | login banner + `ls`→`rls` aliases |
| `build-rootfs.sh` | reproducible rootfs build using the live pacman |

## Design

- **No init.** There is no PID 1 in a chroot. `reich-services` starts daemons
  idempotently and a detached watchdog restarts them if they die.
- **Idempotent** firstboot and service scripts; safe to re-run.
- **Safe mounts.** Everything mounts inside the chroot or a private build tree.
  Never `rm -rf` a tree that may contain mounts; never touch Android's global
  `/dev`, `/dev/pts` or `/dev/binderfs`.
- **Logs are files** (`/var/log/...`) with size-based rotation; syslog-ng was
  rejected because `/dev/log` would live in Android's `/dev`.

## Install

ReichArch's Bootstrap installs these at first install. On a running ReichArch:

```sh
sudo install -m755 bin/* /usr/local/bin/
sudo install -m644 lib/profile.sh /etc/profile.d/reicharch.sh
```

`session.sh` is installed by the app to `/data/local/reicharch/session.sh`
(hot-editable). `build-rootfs.sh` runs on the device as root.

## License

MIT.
