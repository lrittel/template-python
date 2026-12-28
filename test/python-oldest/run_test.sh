#!/usr/bin/env bash
set -euo pipefail

# uv would choose the newest version that the project allows.
export UV_PYTHON=3.10

just check
just build-docs
just run-app --help
