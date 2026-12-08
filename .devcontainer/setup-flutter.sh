#!/usr/bin/env bash
set -e

sudo apt-get update && sudo apt-get install -y \
  curl git unzip xz-utils zip libglu1-mesa clang cmake ninja-build pkg-config libgtk-3-dev

if [ ! -d "/opt/flutter" ]; then
  sudo git clone https://github.com/flutter/flutter.git -b stable --depth 1 /opt/flutter
  sudo chown -R "$(whoami)":"$(whoami)" /opt/flutter
fi

if ! grep -q '/opt/flutter/bin' "$HOME/.bashrc"; then
  echo 'export PATH="/opt/flutter/bin:$PATH"' >> "$HOME/.bashrc"
fi

export PATH="/opt/flutter/bin:$PATH"
flutter config --enable-web
flutter precache --web
