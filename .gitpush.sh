#!/bin/bash
REPO_URL="https://${GITHUB_TOKEN}@github.com/revanthsalagundi/QC_AI_AGENT.git.git"
BRANCH="main"  # Use 'master' if that's your default branch
git config --global user.name "revanthsalagundi"
git config --global user.email "revanth.s@telusinternational.com"

# Initialize the repo if it hasn’t been already
if [ ! -d .git ]; then
echo "Initializing Git repository..."
git init
git remote add origin "$REPO_URL"
git branch -M $BRANCH
fi

# Commit message handling
msg=$1
if [ -z "$msg" ]; then
msg="Auto commit: $(date)"
fi

# Git workflow

git add .
git commit -m "$msg"
git push origin $BRANCH
