#!/usr/bin/env bash
set -euo pipefail
npm install
if [ ! -d android ]; then
  npx cap add android
fi
npx cap sync android
npx cap open android
