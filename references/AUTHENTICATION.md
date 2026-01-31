# Clear Tangle Authentication

## Overview

Clear Tangle requires authentication to access your personal tasks and thoughts.
Three methods are supported:

1. **Browser-based login** (recommended for personal use)
2. **Environment credentials** (for automated setups)
3. **API Key** (coming soon)

## Method 1: Browser Login

Simply say: **"Authenticate with Clear Tangle"**

What happens:
1. A local callback server starts on your machine
2. Your browser opens to https://app.cleartangle.com/login
3. You log in with your Clear Tangle credentials
4. The token is automatically captured and saved
5. You're authenticated!

The token is saved to `~/.clear-tangle-mcp/token.json` and persists across sessions.

### Re-authenticating

If your session expires:
- Say: "Logout from Clear Tangle"
- Then: "Authenticate with Clear Tangle"

## Method 2: Environment Credentials

For hands-free authentication, configure credentials in your OpenClaw config.

**In `~/.openclaw/openclaw.json`:**
```json
{
  "mcp": {
    "servers": {
      "clear-tangle": {
        "command": "npx",
        "args": ["-y", "clear-tangle-mcp"],
        "env": {
          "CLEARTANGLE_USERNAME": "your@email.com",
          "CLEARTANGLE_PASSWORD": "your-password"
        }
      }
    }
  }
}
```

The server will automatically log in when it starts.

### Security Note

Environment credentials are stored in plain text. For better security:
- Use browser-based login for personal machines
- Use environment credentials only for trusted/private setups

## Method 3: API Key (Coming Soon)

A more secure option using API keys is planned for a future release.

## Checking Auth Status

Say: **"Check my Clear Tangle connection"**

This will show:
- Whether you're authenticated
- Token validity
- Backend connectivity status

## Troubleshooting Auth Issues

| Problem | Solution |
|---------|----------|
| "Not authenticated" | Say "Authenticate with Clear Tangle" |
| Browser doesn't open | Manually visit the URL shown, then copy token |
| Token expired | Logout and re-authenticate |
| Wrong account | Logout, then authenticate with correct account |
