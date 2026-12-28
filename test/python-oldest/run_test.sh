#!/usr/bin/env bash
set -euo pipefail

just check
just build-docs
just run-app --help
