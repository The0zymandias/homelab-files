#!/bin/sh
set -eu

USERNAME="brunce"
USER_UID=42069
USER_GID=42069

printf 'Paste the SSH public key: '
read -r PUBKEY

if [ -z "$PUBKEY" ]; then
    echo "Error: no key provided." >&2
    exit 1
fi

if getent group sudo >/dev/null; then
    ADMIN_GROUP="sudo"
elif getent group wheel >/dev/null; then
    ADMIN_GROUP="wheel"
else
    echo "Error: no sudo or wheel group found." >&2
    exit 1
fi

echo "Adding user $USERNAME"
sudo groupadd -g "$USER_GID" "$USERNAME"
sudo useradd -m -s /bin/bash -u "$USER_UID" -g "$USER_GID" "$USERNAME"
sudo usermod -aG "$ADMIN_GROUP" "$USERNAME"
sudo passwd "$USERNAME"

echo "Adding ls aliases to $USERNAME"
BASHRC="/home/$USERNAME/.bashrc"

sudo printf '%s\n' \
    '' \
    '# Custom aliases' \
    'alias ll="ls -lF"' \
    'alias la="ls -aF"' \
    'alias lla="ls -laF"' | sudo tee -a "$BASHRC" >/dev/null
sudo chown "$USER_UID:$USER_GID" "$BASHRC"

echo "Adding the provided pubkey to $USERNAME"
SSH_DIR="/home/$USERNAME/.ssh"
sudo mkdir -p "$SSH_DIR"
sudo chmod 700 "$SSH_DIR"

sudo printf '%s\n' "$PUBKEY" | sudo tee -a "$SSH_DIR/authorized_keys" >/dev/null
sudo chmod 600 "$SSH_DIR/authorized_keys"

sudo chown -R "$USERNAME:$USERNAME" "$SSH_DIR"
