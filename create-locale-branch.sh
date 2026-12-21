#!/usr/bin/env bash
# Helper: create a locale preview branch following CI_CONVENTIONS.md
# Usage: ./create-locale-branch.sh <lang>
LANG="${1:-en}"
BRANCH="fix/locale-${LANG}-$(arch)-v2"
echo "Creating branch: $BRANCH"
git checkout -b "$BRANCH"
