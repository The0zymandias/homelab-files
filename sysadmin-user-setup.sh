#!/bin/sh
set -eu

USERNAME="brunce"
USER_UID=42069
USER_GID=42069

if [ "$(id -u)" -ne 0 ]; then
    echo "Error: This script must be run as root." >&2
    exit 1
fi

if [ $# -ne 1 ]; then
    echo "Usage: $0 \"<ssh pubkey>\" (Quote the key since it contains spaces)" >&2
    exit 1
fi

PUBKEY="$1"

if getent group sudo >/dev/null; then
    ADMIN_GROUP="sudo"
elif getent group wheel >/dev/null; then
    ADMIN_GROUP="wheel"
else
    echo "Error: no sudo or wheel group found." >&2
    exit 1
fi

# basic setup
groupadd -g "$USER_GID" "$USERNAME"
useradd -m -s /bin/bash -u "$USER_UID" -g "$USER_GID" "$USERNAME"
usermod -aG "$ADMIN_GROUP" "$USERNAME"
passwd "$USERNAME"

# ls aliases
printf '%s\n' \
    '' \
    '# Custom aliases' \
    'alias ll="ls -alF"' \
    'alias la="ls -A"' \
    'alias lla="ls -lA"' >> "$BASHRC"
chown "$USER_UID:$USER_GID" "$BASHRC"

# ssh pubkey setup
SSH_DIR="/home/$USERNAME/.ssh"
mkdir -p "$SSH_DIR"
chmod 700 "$SSH_DIR"

printf '%s\n' "$PUBKEY" >> "$SSH_DIR/authorized_keys"
chmod 600 "$SSH_DIR/authorized_keys"

chown -R "$USERNAME:$USERNAME" "$SSH_DIR"
