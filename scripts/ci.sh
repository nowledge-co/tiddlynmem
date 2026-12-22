#!/usr/bin/env bash
set -euo pipefail

npm ci
npm run typecheck
npm test
npm run build
npm run check:package
npm pack --dry-run --ignore-scripts
