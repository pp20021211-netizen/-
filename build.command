#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
xcrun swiftc -module-cache-path "${TMPDIR:-/tmp}/orangebuddy-swift-cache" main.swift -o '橘子跟班.app/Contents/MacOS/MouseBuddy'
codesign --force --sign - '橘子跟班.app'
