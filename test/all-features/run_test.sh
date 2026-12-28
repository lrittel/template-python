#!/usr/bin/env bash
set -euo pipefail

just check
just build-docs
just run-app --help
just run-app foo --flag-a 1 --flag-b "/" --flag-c "c" 1 41 43
