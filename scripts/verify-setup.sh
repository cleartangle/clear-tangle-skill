#!/bin/bash
# verify-setup.sh - Verify Clear Tangle skill setup

echo "=== Clear Tangle Skill Setup Verification ==="
echo ""

# Check if MCP server is installable
echo "1. Checking MCP server availability..."
if npx --yes clear-tangle-mcp --version 2>/dev/null; then
    echo "   OK clear-tangle-mcp is available"
else
    echo "   MISSING clear-tangle-mcp not found"
    echo "   Run: npm install -g clear-tangle-mcp"
fi
echo ""

# Check for saved token
echo "2. Checking authentication..."
TOKEN_FILE="$HOME/.clear-tangle-mcp/token.json"
if [ -f "$TOKEN_FILE" ]; then
    echo "   OK Token file exists at $TOKEN_FILE"
else
    echo "   MISSING No saved token found"
    echo "   Say 'Authenticate with Clear Tangle' to log in"
fi
echo ""

# Check OpenClaw config
echo "3. Checking OpenClaw configuration..."
CONFIG_FILE="$HOME/.openclaw/openclaw.json"
if [ -f "$CONFIG_FILE" ]; then
    if grep -q "clear-tangle" "$CONFIG_FILE"; then
        echo "   OK clear-tangle found in OpenClaw config"
    else
        echo "   MISSING clear-tangle not configured in OpenClaw"
        echo "   Add MCP server config to $CONFIG_FILE"
    fi
else
    echo "   MISSING OpenClaw config not found"
fi
echo ""

# Check skill installation
echo "4. Checking skill installation..."
SKILL_DIR="$HOME/.openclaw/workspace/skills/clear-tangle"
if [ -d "$SKILL_DIR" ]; then
    if [ -f "$SKILL_DIR/SKILL.md" ]; then
        echo "   OK Skill installed at $SKILL_DIR"
    else
        echo "   ERROR Skill directory exists but SKILL.md is missing"
    fi
else
    echo "   NOT INSTALLED Skill not found in OpenClaw skills folder"
    echo "   Copy skill to: $SKILL_DIR"
fi
echo ""

echo "=== Verification Complete ==="
