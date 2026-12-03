#!/bin/bash
set -e

cd "$HOME/scripts/ptujinfo-rss"

exec 9>/tmp/ptujinfo-rss.lock
flock -n 9 || exit 0

export GIT_SSH_COMMAND="ssh -o BatchMode=yes"

.venv/bin/python generate_rss.py

git add rss.xml

if ! git diff --cached --quiet; then
    git commit -m "Update Ptujinfo RSS"
fi

git push origin main
