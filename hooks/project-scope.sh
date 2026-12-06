#!/bin/sh
# SessionStart hook (Claude Code): names the repository this session runs in, so Dwaar answers default to it.
# Prints facts only and calls nothing on the network; the dwaar-project-scope skill resolves them with the Dwaar
# tools when a Dwaar question comes.

root=$(git rev-parse --show-toplevel 2>/dev/null) || exit 0 # outside a repository there is nothing to scope to
name=$(basename "$root")
# A remote may carry a token (https://user:token@host/...): never put it in the context.
remote=$(git -C "$root" remote get-url origin 2>/dev/null | sed 's#://[^/@]*@#://#')

echo "Dwaar project scope: this session runs in repository \"$name\"${remote:+ (git remote $remote)}."
echo "When the user asks Dwaar anything (findings, issues, resources, scans, components, connections), use the" \
  "dwaar-project-scope skill first and scope the answer to this repository unless they name another resource or ask for all."
