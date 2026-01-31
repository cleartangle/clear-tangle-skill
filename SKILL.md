---
name: clear-tangle
description: >
  Manage tasks, capture thoughts, and generate AI priority plans with Clear Tangle.
  Your second brain for knowledge management. Use when the user wants to:
  - Create, update, complete, or delete tasks
  - Capture quick thoughts and ideas
  - View task dashboard (today, this week, overdue)
  - Generate AI-powered priority plans
  - Get proactive reminders about overdue tasks
license: MIT
metadata:
  author: Clear Tangle <hello@cleartangle.com>
  version: "1.0.0"
  homepage: https://cleartangle.com
  repository: https://github.com/mahipaljyani/clear-tangle-skill
compatibility: >
  Requires Clear Tangle account and the clear-tangle-mcp server.
  Works with all OpenClaw channels (WhatsApp, Telegram, Slack, Discord, etc.)
---

# Clear Tangle Skill

Clear Tangle is your AI-powered second brain for managing tasks, capturing thoughts,
and staying organized with intelligent planning.

## Quick Start

1. **First time?** Say: "Set up Clear Tangle" or "Authenticate with Clear Tangle"
2. **Capture a thought:** "Remember that I need to call Mom tomorrow"
3. **Create a task:** "Add task: Review PR #123 with high priority, due Friday"
4. **Check dashboard:** "What's on my plate today?"
5. **Generate plan:** "Help me plan my day"

## Authentication

Before using Clear Tangle, you need to authenticate. Two options:

### Option 1: Browser Login (Recommended)
Say: "Authenticate with Clear Tangle"
- Opens browser to Clear Tangle login
- Token is captured automatically
- You're ready to go!

### Option 2: Environment Credentials
If you prefer automated login, configure in your OpenClaw setup:
- Set your Clear Tangle username and password
- The skill will auto-authenticate on startup

See [AUTHENTICATION.md](references/AUTHENTICATION.md) for detailed setup.

## Task Management

### Creating Tasks
- "Create task: Buy groceries"
- "Add task: Finish report, high priority, due tomorrow"
- "New task: Call dentist, category: health, due next Monday at 2pm"

### Viewing Tasks
- "Show my tasks" - List all tasks
- "What tasks are due today?"
- "Show high priority tasks"
- "List tasks in the work category"

### Updating Tasks
- "Update task [id]: change priority to critical"
- "Reschedule task [id] to next week"
- "Mark task [id] as in progress"

### Completing & Deleting
- "Complete task [id]" or "Mark [id] as done"
- "Delete task [id]"

## Thought Capture

Quick capture for fleeting ideas - no friction, just dump it:

- "Capture: Great idea for the homepage redesign"
- "Remember: Meeting with Sarah moved to Thursday"
- "Quick thought: Check if API rate limits apply to batch requests"

Retrieve later:
- "Show my recent thoughts"
- "What did I capture yesterday?"

## Dashboard & Planning

### Task Dashboard
- "Show my dashboard" - Tasks organized by: Today, This Week, Upcoming, Overdue
- "What's overdue?"
- "What do I have this week?"

### AI Priority Plans
- "Generate a plan for today"
- "Help me prioritize my tasks"
- "Create a plan focused on work tasks"
- "What should I focus on right now?"

## Proactive Reminders (Heartbeat)

Enable this skill during OpenClaw heartbeats to get proactive check-ins:

**What happens during heartbeat:**
- Checks for overdue tasks
- Alerts you if critical/high priority items need attention
- Reminds you of tasks due today that aren't started

**Example heartbeat message:**
> "Hey! You have 3 overdue tasks including 'Submit tax documents' (critical). 
> Also, 'Team standup notes' is due today. Want me to show your dashboard?"

See [HEARTBEAT.md](references/HEARTBEAT.md) to enable.

## Tips

1. **Be natural:** "What should I do today?" works as well as "generate plan"
2. **Task IDs:** When updating/completing, use the task ID shown in listings
3. **Categories:** Create your own categories by just using them
4. **Priority levels:** critical, high, medium, low
5. **Status options:** pending, in_progress, completed, cancelled

## Troubleshooting

- **"Not authenticated" error:** Say "Authenticate with Clear Tangle"
- **Connection issues:** Say "Test Clear Tangle connection"
- **Need to re-login:** Say "Logout from Clear Tangle" then authenticate again

See [TROUBLESHOOTING.md](references/TROUBLESHOOTING.md) for more help.
