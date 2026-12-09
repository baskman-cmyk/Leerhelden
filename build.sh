#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
sha256sum --check <<'CHECKSUMS'
66a3b4d5b1aeaaaf6f55cc031153a0ca93372c57e9a0eb6e30567d536f934121  site-v27-part-aa
8f732034fccd95936999b0c2d0d4292aa1312e85e690501e6d97a178b685d6d0  site-v27-part-ab
70d85bee26e6d2d725f070b1b8810b5ed534491c2e790651eb37f7b8327142da  site-v27-part-ac
CHECKSUMS
stage_dir="$(mktemp -d .leerhelden-build.XXXXXX)"
trap 'rm -rf "$stage_dir"' EXIT
cat site-v27-part-aa site-v27-part-ab site-v27-part-ac | tar -xzf - -C "$stage_dir"
test -f "$stage_dir/dist/index.html"
test -f "$stage_dir/dist/ouders/index.html"
test -f "$stage_dir/dist/wereld/data/wereld-bank.json"
test -f "$stage_dir/dist/wereld/data/verhalen.json"
test -f "$stage_dir/dist/wereld/canon/index.html"
test -f "$stage_dir/dist/taalhelden/data/startchecks.json"
test -f "$stage_dir/dist/shared/family.js"
rm -rf dist
mv "$stage_dir/dist" dist
