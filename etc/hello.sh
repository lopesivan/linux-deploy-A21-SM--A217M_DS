#!/usr/bin/env bash
set -e
set -u
set -o pipefail

echo The message!
ip addr show wlan0 | awk '/inet / {print $2}' | cut -d/ -f1

exit 0
