#!/bin/bash

# Exit on any error
set -e

# Variables
FEATURE_BRANCH="feature"
TARGET_BRANCH="master"
COMMIT_MESSAGE="Update info.txt"

echo "Fetching latest changes..."
git fetch origin

echo "Checking out to $TARGET_BRANCH branch..."
git checkout $TARGET_BRANCH

echo "Getting commit hash for message: '$COMMIT_MESSAGE' from branch $FEATURE_BRANCH..."
COMMIT_HASH=$(git log $FEATURE_BRANCH --grep="$COMMIT_MESSAGE" --pretty=format:"%H" -n 1)

if [ -z "$COMMIT_HASH" ]; then
  echo "Commit with message '$COMMIT_MESSAGE' not found in $FEATURE_BRANCH branch."
  exit 1
fi

echo "Found commit: $COMMIT_HASH"
echo "Cherry-picking commit into $TARGET_BRANCH..."

git cherry-pick $COMMIT_HASH

echo "Pushing changes to origin/$TARGET_BRANCH..."
git push origin $TARGET_BRANCH

echo "Commit successfully cherry-picked and pushed to $TARGET_BRANCH."
