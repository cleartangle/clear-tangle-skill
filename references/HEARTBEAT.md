# Heartbeat & Proactive Reminders

## What are Heartbeats?

OpenClaw has a "heartbeat" feature - periodic check-ins where your assistant 
proactively reaches out to help you stay on track.

## Clear Tangle Heartbeat Integration

When enabled, this skill will check your Clear Tangle during heartbeats and 
alert you about:

1. **Overdue tasks** - Especially critical/high priority ones
2. **Tasks due today** - That haven't been started
3. **Critical items** - Regardless of due date

## Example Heartbeat Message

> Hey! Quick heads up from Clear Tangle:
> 
> **Overdue (3 tasks):**
> - Submit tax documents (CRITICAL) - 2 days overdue
> - Reply to client email (HIGH) - 1 day overdue
> - Update project timeline (MEDIUM) - 3 days overdue
>
> **Due Today (2 tasks):**
> - Team standup notes (not started)
> - Review PR #456 (not started)
>
> Want me to show your full dashboard or help you plan?

## Enabling Heartbeat Support

### Step 1: Enable heartbeats in OpenClaw

In your `~/.openclaw/openclaw.json`:
```json
{
  "heartbeat": {
    "enabled": true,
    "intervalMinutes": 120,
    "channels": ["telegram"]
  }
}
```

### Step 2: Mention Clear Tangle in heartbeat config

The exact configuration depends on your OpenClaw version. Generally:
```json
{
  "heartbeat": {
    "skills": ["clear-tangle"],
    "instructions": "Check Clear Tangle for overdue or urgent tasks"
  }
}
```

## Customizing Heartbeat Behavior

You can ask your assistant to adjust:

- "Only alert me about critical tasks in heartbeats"
- "Include overdue tasks in your check-ins"
- "Don't bug me about low priority stuff"

## Quiet Hours

Heartbeats respect OpenClaw's quiet hours settings. Configure those separately 
to avoid late-night reminders.

## Manual Check

Don't want to wait for a heartbeat? Just ask:

- "Any urgent tasks I should know about?"
- "What's overdue?"
- "Anything critical I'm forgetting?"
