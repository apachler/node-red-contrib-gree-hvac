#!/bin/sh
# SessionStart hook (.claude/settings.json), run for everyone who uses Claude
# Code in a clone of this repo, so it must not touch a contributor's setup.
# Both steps apply only when origin is exactly the maintainer's repo, on
# GitHub or behind the git proxy of Claude Code on the web.
cd "$(dirname "$0")/.." || exit 1

case "$(git remote get-url origin 2>/dev/null)" in
    *github.com[/:]apachler/node-red-contrib-gree-hvac | \
    *github.com[/:]apachler/node-red-contrib-gree-hvac/ | \
    *github.com[/:]apachler/node-red-contrib-gree-hvac.git | \
    *github.com:[0-9]*/apachler/node-red-contrib-gree-hvac.git | \
    http://*@127.0.0.1:[0-9]*/git/apachler/node-red-contrib-gree-hvac) ;;
    *) exit 0 ;;
esac

# Fresh cloud sessions (Claude Code on the web) start without any git
# identity: attribute their commits to the repository owner. A clone with an
# identity of its own (repo-local or global) is left alone, because a
# contributor's direct clone has this same origin URL; the owner's machines
# pick the personal identity per remote in their own git config.
if [ -z "$(git config user.email)" ]; then
    git config user.name "Andreas Pachler"
    git config user.email "apachler@paan-systems.com"
fi

# This fork has an `upstream` remote (inwaar), and gh resolves bare commands
# (gh pr create/list/checks) to it unless a default repo is set. Pin the fork
# as gh's default — the same repo-local config `gh repo set-default` writes.
git config remote.origin.gh-resolved base
