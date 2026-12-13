#!/bin/sh
# Syntax gate for every script in the repo.
set -eu
cd "$(dirname "$0")/.."

for f in bin/* lib/*.sh; do
    case "$(head -n1 "$f")" in
        *bash*) bash -n "$f" ;;
        *) sh -n "$f" ;;
    esac
done
bash -n scripts/build-rootfs.sh
echo "reich-os syntax: ok"
