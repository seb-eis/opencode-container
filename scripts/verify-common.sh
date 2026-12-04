#!/bin/sh
# Common health check for every opencode image.
#
# Runs as the runtime user during the base image build and from `make check`
# inside each derived variant. Keep it limited to tools the shared base
# provides; variant-specific checks stay in the variant containerfile.
set -eu

git --version
rg --version
fd --version
jq --version
sqlite3 --version
sqlite3_analyzer --version
opencode --version

# Basic toolbox added to the shared base.
file --version
unzip -v >/dev/null
zip -v >/dev/null
zstd --version
lsof -v 2>&1 | grep -qi lsof
ss -V
pstree --version >/dev/null
man --version >/dev/null
ssh -V 2>&1 | grep -qi openssh
rsync --version >/dev/null
xxd -l 1 /dev/null
shellcheck --version >/dev/null
shfmt --version >/dev/null
git lfs version >/dev/null

test -w /home/node/.config/opencode
test -w /home/node/.local/share/opencode
test -w /home/node/.local/share/opencode/snapshot

# Shared agents are baked in as system configuration and must be discoverable
# by the runtime user.
for agent in sys-copilot sys-lead sys-builder sys-review; do
	test -s "/etc/opencode/agents/$agent.md"
done
opencode debug agents | jq -e '(["sys-copilot", "sys-lead", "sys-builder", "sys-review"] - map(.id)) | length == 0' >/dev/null

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp" /tmp/npm-cache' EXIT
sqlite3 "$tmp/check.db" 'CREATE TABLE t(x); INSERT INTO t VALUES (1);'
sqlite3_analyzer "$tmp/check.db" >/dev/null
sqldiff "$tmp/check.db" "$tmp/check.db" >/dev/null
showdb "$tmp/check.db" >/dev/null
npm install --cache /tmp/npm-cache --prefix "$tmp" cowsay >/dev/null
"$tmp/node_modules/.bin/cowsay" -t ok >/dev/null
