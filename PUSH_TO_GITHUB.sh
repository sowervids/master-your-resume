#!/usr/bin/env bash
#
# One-shot script to push this folder to github.com/SowerVids/master-your-resume
# as a brand new public repo.
#
# Run this once from inside the master-your-resume folder, while signed in as SowerVids.
# Requires: gh CLI (https://cli.github.com/) authenticated as SowerVids.
#
# If you prefer manual steps, see the "Manual push" section at the bottom of this file.

set -e

REPO_NAME="master-your-resume"
ORG="SowerVids"
DESCRIPTION="Free, AI-powered interview mentor. Drop in your resume, master your skills, crush technical interviews. A companion to the SOWER YouTube channel."

# --- sanity checks ---------------------------------------------------------

if ! command -v git >/dev/null 2>&1; then
  echo "ERROR: git is not installed. Install it first: https://git-scm.com/downloads"
  exit 1
fi

if ! command -v gh >/dev/null 2>&1; then
  echo "ERROR: GitHub CLI (gh) is not installed."
  echo "Install it: https://cli.github.com/"
  echo "Or use the Manual push instructions at the bottom of this script."
  exit 1
fi

GH_USER="$(gh api user --jq .login 2>/dev/null || true)"
if [ -z "$GH_USER" ]; then
  echo "ERROR: gh CLI is not authenticated. Run:  gh auth login"
  exit 1
fi

if [ "$GH_USER" != "$ORG" ]; then
  echo "WARNING: gh is currently authenticated as '$GH_USER', not '$ORG'."
  echo "If you continue, the repo will be created under '$GH_USER'."
  read -r -p "Continue anyway? [y/N] " yn
  case "$yn" in
    [yY]*) ORG="$GH_USER" ;;
    *) echo "Aborted."; exit 1 ;;
  esac
fi

# --- local git init --------------------------------------------------------

if [ ! -d .git ]; then
  git init -b main
fi

git add -A
if git diff --cached --quiet; then
  echo "No changes to commit."
else
  git commit -m "Initial commit: Master Your Resume interview mentor"
fi

# --- create remote repo ----------------------------------------------------

if gh repo view "$ORG/$REPO_NAME" >/dev/null 2>&1; then
  echo "Remote repo $ORG/$REPO_NAME already exists. Skipping create."
else
  echo "Creating public repo $ORG/$REPO_NAME ..."
  gh repo create "$ORG/$REPO_NAME" --public --description "$DESCRIPTION" --source=. --remote=origin --push
  echo
  echo "Done. Repo is live at: https://github.com/$ORG/$REPO_NAME"
  exit 0
fi

# --- push if repo already existed ------------------------------------------

if ! git remote get-url origin >/dev/null 2>&1; then
  git remote add origin "https://github.com/$ORG/$REPO_NAME.git"
fi

git push -u origin main
echo
echo "Done. Repo is live at: https://github.com/$ORG/$REPO_NAME"


# =============================================================================
# Manual push (if you don't want to install gh CLI):
#
# 1. On github.com (signed in as SowerVids), create a new PUBLIC repo named
#    "master-your-resume". Do NOT initialize it with a README, license, or
#    .gitignore (this repo already has them).
#
# 2. From inside this folder, run:
#
#      git init -b main
#      git add -A
#      git commit -m "Initial commit: Master Your Resume interview mentor"
#      git remote add origin https://github.com/SowerVids/master-your-resume.git
#      git push -u origin main
#
# 3. Visit https://github.com/SowerVids/master-your-resume — done.
# =============================================================================
