#!/bin/bash

# LinkedIn Signal Scanner - One-Command Installer
# Installs all LinkedIn signal skills into your Claude Code environment

set -e

SKILLS_DIR=".claude/skills"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
SOURCE_DIR="$SCRIPT_DIR/skills"

echo ""
echo "=================================="
echo "  LinkedIn Signal Scanner"
echo "=================================="
echo ""

# Create .claude/skills directory if it doesn't exist
mkdir -p "$SKILLS_DIR"

# List of skills to install
SKILLS=(
  "linkedin-signal"
  "linkedin-signals-batch"
  "linkedin-signal-report-pdf"
)

# Copy each skill
for skill in "${SKILLS[@]}"; do
  mkdir -p "$SKILLS_DIR/$skill"
  cp "$SOURCE_DIR/$skill/skill.md" "$SKILLS_DIR/$skill/skill.md"
  echo "  Installed: $skill"
done

# Create outputs directory
mkdir -p outputs

echo ""
echo "=================================="
echo "  Installation Complete!"
echo "=================================="
echo ""
echo "Available commands:"
echo ""
echo "  /linkedin-signal <target>         Scan one person/company for buying signals"
echo "  /linkedin-signals-batch <list>    Batch scan 5-10 targets, prioritize outreach"
echo "  /linkedin-signal-report-pdf       Generate PDF from last scan"
echo ""
echo "Examples:"
echo "  /linkedin-signal Sarah Chen, Acme Corp"
echo "  /linkedin-signal https://linkedin.com/in/sarahchen"
echo "  /linkedin-signals-batch Sarah Chen Acme Corp, John Doe Beta Inc, Jane Smith Gamma Co"
echo ""
