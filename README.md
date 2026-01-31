# Clear Tangle Skill for OpenClaw

Manage your tasks, capture thoughts, and generate AI priority plans with Clear Tangle
directly from your OpenClaw assistant.

## What is Clear Tangle?

Clear Tangle is an AI-powered knowledge management PWA - your "second brain" for:
- Task management with priorities and due dates
- Quick thought capture
- AI-generated priority plans
- Semantic search across your knowledge

## Features

- **Task Management**: Create, update, complete, and delete tasks
- **Thought Capture**: Quickly dump ideas without friction
- **Dashboard**: See tasks organized by today, this week, overdue
- **AI Planning**: Generate smart priority plans
- **Heartbeat Support**: Get proactive reminders about overdue tasks

## Installation

### For OpenClaw Users

1. **Install the skill:**
   ```bash
   # Copy to your OpenClaw skills folder
   cp -r clear-tangle ~/.openclaw/workspace/skills/
   ```

2. **Configure the MCP server** (add to `~/.openclaw/openclaw.json`):
   ```json
   {
     "mcp": {
       "servers": {
         "clear-tangle": {
           "command": "npx",
           "args": ["-y", "clear-tangle-mcp"]
         }
       }
     }
   }
   ```

3. **Authenticate:**
   Tell your OpenClaw: "Authenticate with Clear Tangle"

### Environment Credentials (Optional)

For automated authentication, add to your config:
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

## Usage Examples

| Say this... | To do this... |
|-------------|---------------|
| "What's on my plate today?" | View today's tasks |
| "Add task: Review PR with high priority" | Create a task |
| "Remember: Call the bank about loan" | Capture a thought |
| "Help me plan my day" | Generate AI priority plan |
| "What's overdue?" | See overdue tasks |
| "Complete task abc123" | Mark task as done |

## Heartbeat Integration

Enable proactive reminders by mentioning this skill in your heartbeat config.
The skill will check for overdue and due-today tasks during each heartbeat.

## Requirements

- OpenClaw (any recent version)
- Clear Tangle account (https://cleartangle.com)
- Node.js 18+ (for the MCP server)

## Links

- [Clear Tangle App](https://app.cleartangle.com)
- [MCP Server on npm](https://www.npmjs.com/package/clear-tangle-mcp)
- [MCP Server Source](https://github.com/mahipaljyani/clear-tangle-mcp)

## License

MIT
