#!/usr/bin/env bash

# PARA Initialization Script for Second Brain
# Scaffolds the PARA directory structure.

set -euo pipefail

# Default target directory
TARGET_DIR="."

# PARA Directories as defined in the second-brain-skill
PARA_DIRS=("Inbox" "Projects" "Areas" "Resources" "Archives")

# ANSI color codes for feedback
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

usage() {
  echo "Usage: $0 [-d <directory>]"
  echo ""
  echo "Options:"
  echo "  -d <directory>  Target directory to initialize (default: current directory)"
  echo "  -h              Show this help message"
  exit 1
}

# Parse options
while getopts "d:h" opt; do
  case $opt in
    d)
      TARGET_DIR="$OPTARG"
      ;;
    h)
      usage
      ;;
    \?)
      usage
      ;;
  esac
done

# Ensure target directory exists
if [ ! -d "$TARGET_DIR" ]; then
  echo -e "${YELLOW}Creating target directory: $TARGET_DIR...${NC}"
  mkdir -p "$TARGET_DIR"
fi

# Convert to absolute path for clarity in feedback
ABS_TARGET_DIR=$(cd "$TARGET_DIR" && pwd)

echo -e "${BLUE}🧠 Initializing Second Brain PARA structure in:${NC} $ABS_TARGET_DIR"

CREATED_COUNT=0
EXISTED_COUNT=0

for dir in "${PARA_DIRS[@]}"; do
  DIR_PATH="$ABS_TARGET_DIR/$dir"
  if [ -d "$DIR_PATH" ]; then
    echo -e "  ${YELLOW}基础 ⏭️  $dir${NC} already exists."
    EXISTED_COUNT=$((EXISTED_COUNT + 1))
  else
    if mkdir -p "$DIR_PATH"; then
      # Add a .keep file to ensure empty directories are trackable by Git
      touch "$DIR_PATH/.keep"
      echo -e "  ${GREEN}✅ Created $dir/${NC}"
      CREATED_COUNT=$((CREATED_COUNT + 1))
    else
      echo -e "  ${RED}❌ Failed to create $dir/${NC}" >&2
      exit 1
    fi
  fi
done

echo -e "\n${BLUE}✨ Initialization complete!${NC}"
echo -e "   Created: ${CREATED_COUNT}"
echo -e "   Already existed: ${EXISTED_COUNT}"
echo -e "\nNext step: Use ${BLUE}/second-brain:capture${NC} in $ABS_TARGET_DIR to start collecting your ideas."

