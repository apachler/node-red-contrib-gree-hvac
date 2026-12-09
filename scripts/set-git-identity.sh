#!/bin/sh
# SessionStart hook (.claude/settings.json), run for everyone who uses Claude
# Code in a clone of this repo, so it must not touch a contributor's setup.
# Both steps apply only when origin is exactly the maintainer's repo.
cd "$(dirname "$0")/.." || exit 1

case "$(git remote get-url origin 2>/dev/null)" in
    *[/:]apachler/node-red-contrib-gree-hvac|*[/:]apachler/node-red-contrib-gree-hvac.git) ;;
    *) exit 0 ;;
esac

# Commits here go out under the owner's personal identity. This is set
# repo-locally even when a global identity exists: the machines this repo is
# worked on carry an employer identity globally, which would otherwise win.
git config user.name "Andreas Pachler"
git config user.email "apachler@paan-systems.com"

# This fork has an `upstream` remote (inwaar), and gh resolves bare commands
# (gh pr create/list/checks) to it unless a default repo is set. Pin the fork
# as gh's default — the same repo-local config `gh repo set-default` writes.
git config remote.origin.gh-resolved base
