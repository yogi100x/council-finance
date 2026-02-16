#!/bin/bash
# Finance & CFO Council for Claude Code - Installer
# Usage: bash <(curl -s https://raw.githubusercontent.com/yogi100x/council-finance/main/install.sh)

set -e

REPO="yogi100x/council-finance"
BRANCH="main"
BASE_URL="https://raw.githubusercontent.com/${REPO}/${BRANCH}"

echo "Installing Finance & CFO Council skill for Claude Code..."
echo ""

# Check if .claude directory exists
if [ ! -d ".claude" ]; then
  echo "Creating .claude directory..."
  mkdir -p .claude
fi

# Create skill directory
mkdir -p .claude/skills/council-finance

# Download skill file
echo "Downloading council-finance..."
curl -sL "${BASE_URL}/council-finance/skill.md" -o .claude/skills/council-finance/skill.md

echo ""
echo "Installed successfully!"
echo ""
echo "  council-finance -> .claude/skills/council-finance/skill.md"
echo ""
echo "Usage:"
echo "  Full review:    'council-finance review [artifact]'"
echo "  Quick review:   'council-finance quick [artifact]'"
echo "  Ask a question: 'ask the finance council: [question]'"
echo "  Stress test:    'finance stress test [pricing/model]'"
echo "  Get estimate:   'finance estimate: [cost question]'"
echo ""
