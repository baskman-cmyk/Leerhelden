#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
sha256sum --check <<'CHECKSUMS'
f36a0f642c14f8f09457b619c02f91129f946dd278c40e12a0d337f6ab8d32d1  site-v27-part-aa
23bacb31eb85a99cd4b52e232bf8d4dd3be1cb61f49827416ecf0742c5e50299  site-v27-part-ab
5bed960a1f1e8c8bea2e19454138ed7b4236d532cb62c19d5ba88c5ff773d036  site-v27-part-ac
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
