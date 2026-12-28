#!/usr/bin/env bash
set -euo pipefail

# uv would choose the newest version that the project allows.
export UV_PYTHON=3.10

just check
just run-app --help
