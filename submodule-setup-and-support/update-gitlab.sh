#!/bin/bash

# update-submodule.sh

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

SUBMODULE_PATH="submodules/gitlab-pavlovia"

# Check if we're in a git repo
if ! git rev-parse --git-dir > /dev/null 2>&1; then
    echo -e "${RED}Error: Not a git repository${NC}"
    exit 1
fi

# Check if submodule exists using git's own command (most reliable)
if ! git submodule status | grep -q "$SUBMODULE_PATH"; then
    echo -e "${RED}Error: Submodule $SUBMODULE_PATH not found in .gitmodules${NC}"
    echo "Available submodules:"
    git submodule status || echo "(none)"
    exit 1
fi

# Check if submodule is initialized (has content)
if ! git submodule status | grep -q "^[0-9a-f] $SUBMODULE_PATH "; then
    echo -e "${YELLOW}Submodule not initialized yet. Initializing...${NC}"
    git submodule update --init "$SUBMODULE_PATH"
    
    if [ $? -ne 0 ]; then
        echo -e "${RED}Failed to initialize submodule${NC}"
        exit 1
    fi
fi

echo -e "${BLUE}Updating submodule...${NC}"

# Method A: Go inside and pull
cd "$SUBMODULE_PATH" || exit 1

echo "Current commit:"
git log --oneline -1

echo -e "${YELLOW}Pulling latest from GitLab...${NC}"
git pull origin master

PULL_STATUS=$?
cd ..

if [ $PULL_STATUS -ne 0 ]; then
    echo -e "${RED}Failed to pull from GitLab${NC}"
    exit 1
fi

echo -e "${GREEN}✅ Submodule updated${NC}"

# Check if reference changed (compare current HEAD vs what parent recorded)
if git diff --quiet HEAD -- "$SUBMODULE_PATH"; then
    echo -e "${YELLOW}No changes - submodule reference is already up to date${NC}"
    exit 0
fi

# Show the change
echo -e "${BLUE}Submodule reference changed:${NC}"
git diff --stat "$SUBMODULE_PATH"

# Commit the new reference
git add "$SUBMODULE_PATH"
NEW_COMMIT=$(cd "$SUBMODULE_PATH" && git rev-parse --short HEAD)
git commit -m "chore: bump gitlab submodule to $NEW_COMMIT"

echo -e "${YELLOW}Pushing to GitHub...${NC}"
git push origin main

if [ $? -eq 0 ]; then
    echo -e "${GREEN}✅ Done! Updated and pushed${NC}"
else
    echo -e "${RED}❌ Push failed${NC}"
    exit 1
fi
