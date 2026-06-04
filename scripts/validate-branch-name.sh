#!/usr/bin/env bash

# validate-branch-name.sh
#
# Usage: ./validate-branch-name.sh <branch-name>
#
# This script validates that a given branch name conforms to the expected pattern:
#   <type>/<WORK_ITEM>-<short-description>
#
# Where <type> is one of feature, bugfix, hotfix or chore.
# WORK_ITEM is an uppercase project key followed by a numeric identifier (e.g. ABC-123).
# The short description is lowercase, uses hyphens as separators and contains at least one word.

BRANCH_NAME="$1"

if [[ -z "$BRANCH_NAME" ]]; then
  echo "Usage: $0 <branch-name>"
  exit 1
fi

if [[ "$BRANCH_NAME" =~ ^(feature|bugfix|hotfix|chore)/[A-Z]+-[0-9]+-[a-z0-9-]+$ ]]; then
  echo "Branch name '$BRANCH_NAME' is valid."
  exit 0
else
  echo "Invalid branch name: '$BRANCH_NAME'"
  echo "Expected format: feature/ABC-123-short-description"
  exit 2
fi