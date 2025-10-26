#!/bin/bash

# This script makes repositories private ONLY IF they meet 3 criteria:
# 1. They are currently PUBLIC.
# 2. They are NOT forks (i.e., you created them).
# 3. They HAVE 0 forks (i.e., no one has forked them).
#
# WARNING: This action is still irreversible for the repos it finds.

echo "Connecting to GitHub to fetch your repositories..."

# Get a list of repos filtering for all three conditions:
# 'isPrivate:false' AND 'isFork:false' AND 'forkCount:0'
# This is the corrected line:
# This is the corrected line:
REPOS_TO_UPDATE=$(gh repo list --limit 1000 --json nameWithOwner,isPrivate,isFork,forkCount --jq '.[] | select(.isPrivate == false and .isFork == false and .forkCount == 0) | .nameWithOwner')

if [ -z "$REPOS_TO_UPDATE" ]; then
  echo "✅ No repositories found that match all criteria."
  echo "   (Criteria: Public, Not a fork, and 0 forks)"
  exit 0
fi

echo "The following repositories will be made PRIVATE:"
echo "(Criteria: Public, You are the owner, Has 0 forks)"
echo "-----------------------------------------------------"
echo "$REPOS_TO_UPDATE"
echo "-----------------------------------------------------"

# Ask for confirmation before proceeding
read -p "Are you absolutely sure you want to continue? (y/n) " -n 1 -r
echo    # move to a new line

if [[ $REPLY =~ ^[Yy]$ ]]; then
  echo "Proceeding..."
  echo "$REPOS_TO_UPDATE" | while read -r repo; do
    echo "Making '$repo' private..."
    gh repo edit "$repo" --visibility private --accept-visibility-change-consequences
    if [ $? -eq 0 ]; then
      echo "✅ Successfully made '$repo' private."
    else
      echo "❌ Failed to make '$repo' private."
    fi
  done
  echo "All done."
else
  echo "Operation cancelled."
fi