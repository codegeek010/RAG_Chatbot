#!/bin/bash

# Config
GITHUB_USERNAME="codegeek010"
GITHUB_EMAIL="codegeek010@gmail.com"
REPO_NAME="RAG_Chatbot"
REPO_DESCRIPTION="A RAG chatbot built with FastAPI, PostgreSQL, ChromaDB, and Ollama LLaMA 3 for intelligent document Q&A."
COMMIT_DATE="2023-05-09T10:00:00"
COMMIT_MESSAGE="Initial commit"
REPO_PRIVATE=false

echo ":rocket: Creating repo with past commit date..."

# Init repo
rm -rf .git
git init

# Git config
git config user.name "$GITHUB_USERNAME"
git config user.email "$GITHUB_EMAIL"

# Add files
git add .

# Set past date
export GIT_AUTHOR_DATE="$COMMIT_DATE"
export GIT_COMMITTER_DATE="$COMMIT_DATE"

# Commit
git commit -m "$COMMIT_MESSAGE"

# Create repo (will prompt for token securely)
curl -u "$GITHUB_USERNAME" \
-X POST https://api.github.com/user/repos \
-d "{
  \"name\": \"$REPO_NAME\",
  \"description\": \"$REPO_DESCRIPTION\",
  \"private\": $REPO_PRIVATE
}"

# Add remote (no token in URL)
git remote add origin https://github.com/$GITHUB_USERNAME/$REPO_NAME.git

git branch -M main

# Push (will ask for credentials)
git push -u origin main

# Verify commit date
git log --pretty=format:"%h | %ad | %cd | %s" --date=iso | head -1

echo ":tada: Done!"
echo "Repo: https://github.com/$GITHUB_USERNAME/$REPO_NAME"


