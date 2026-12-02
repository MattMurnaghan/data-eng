#!/bin/sh
set -eu

root_dir=$(CDPATH= cd "$(dirname "$0")/../.." && pwd)
secret_dir="$root_dir/.secrets"
umask 077
mkdir -p "$secret_dir"
chmod 700 "$secret_dir"

for name in postgres-admin-password postgres-service-password; do
    path="$secret_dir/$name"
    if [ -s "$path" ]; then
        continue
    fi

    password=$(od -An -N 24 -tx1 /dev/urandom | tr -d '[:space:]')
    if [ "${#password}" -ne 48 ]; then
        echo "Could not generate the PostgreSQL password for $name." >&2
        exit 1
    fi
    (set -C; printf '%s\n' "$password" > "$path")
    # PostgreSQL reads the secret as its unprivileged user inside the container.
    chmod 644 "$path"
done
