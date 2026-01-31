# Troubleshooting

## Common Issues

### "Not authenticated" Error

**Cause:** No valid authentication token

**Solution:**
1. Say: "Authenticate with Clear Tangle"
2. Complete the browser login
3. Try your command again

### "Cannot connect to backend" Error

**Cause:** Network issue or backend is down

**Solution:**
1. Check your internet connection
2. Say: "Test Clear Tangle connection" to diagnose
3. Try again in a few minutes

### Token Expired

**Cause:** Auth tokens expire after 24 hours

**Solution:**
1. Say: "Logout from Clear Tangle"
2. Say: "Authenticate with Clear Tangle"

### Browser Doesn't Open

**Cause:** System can't open default browser

**Solution:**
1. Look for the login URL in the response
2. Manually open that URL in your browser
3. Complete login - token will still be captured

### Wrong Account

**Cause:** Logged into wrong Clear Tangle account

**Solution:**
1. Say: "Logout from Clear Tangle"
2. Say: "Authenticate with Clear Tangle"
3. Log in with the correct account

### MCP Server Not Running

**Cause:** The Clear Tangle MCP server isn't configured

**Solution:**
1. Verify your `~/.openclaw/openclaw.json` has the MCP server configured
2. Restart OpenClaw
3. Try: "Test Clear Tangle connection"

### Task Not Found

**Cause:** Invalid task ID or task was deleted

**Solution:**
1. Say: "List my tasks" to get current task IDs
2. Use the correct ID from the list

## Diagnostic Commands

| Command | What it does |
|---------|--------------|
| "Test Clear Tangle connection" | Full connectivity test |
| "Check my Clear Tangle auth" | Verify authentication status |
| "Show Clear Tangle status" | Overview of connection state |

## Getting Help

If issues persist:
1. Check [Clear Tangle Status](https://status.cleartangle.com) for outages
2. Visit [GitHub Issues](https://github.com/mahipaljyani/clear-tangle-mcp/issues)
3. Join the OpenClaw Discord and ask in #skills

## Logs

MCP server logs are written to stderr. Check your OpenClaw logs for 
detailed error messages from the Clear Tangle server.
