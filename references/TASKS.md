# Task Management Reference

## Task Properties

| Property | Type | Description |
|----------|------|-------------|
| id | UUID | Unique task identifier |
| title | string | Task title (required) |
| description | string | Detailed description |
| status | enum | pending, in_progress, completed, cancelled |
| priority | enum | critical, high, medium, low |
| due_date | date | YYYY-MM-DD format |
| due_time | time | HH:MM format |
| category | string | Custom category name |
| created_at | datetime | When task was created |
| updated_at | datetime | Last modification time |

## Creating Tasks

**Basic:**
- "Create task: Buy milk"
- "Add task titled Review documentation"

**With priority:**
- "Create task: Fix bug in login, priority critical"
- "Add high priority task: Call client"

**With due date:**
- "Create task: Submit report, due Friday"
- "Add task: Team meeting, due 2024-02-15 at 10:00"

**With category:**
- "Create task: Update resume, category: career"
- "Add task: Gym workout, category health, due tomorrow"

**Full example:**
- "Create task: Quarterly review presentation, high priority, due next Monday at 9am, category: work"

## Listing Tasks

**All tasks:**
- "Show my tasks"
- "List all tasks"

**Filtered by status:**
- "Show pending tasks"
- "List completed tasks"
- "What's in progress?"

**Filtered by priority:**
- "Show critical tasks"
- "List high priority items"

**Filtered by category:**
- "Show work tasks"
- "List tasks in category health"

**Combined filters:**
- "Show high priority pending tasks"
- "List overdue work tasks"

## Updating Tasks

Use the task ID (shown when listing):

- "Update task abc123: change title to New Title"
- "Update task abc123: set priority to high"
- "Update task abc123: due date tomorrow"
- "Update task abc123: status in_progress"
- "Update task abc123: category changed to personal"

## Completing Tasks

- "Complete task abc123"
- "Mark task abc123 as done"
- "Finish task abc123"

## Deleting Tasks

- "Delete task abc123"
- "Remove task abc123"

## Task Dashboard

Get tasks organized by timeframe:

- "Show my dashboard"
- "Show task dashboard"

Returns:
- **Today**: Tasks due today
- **This Week**: Tasks due within 7 days
- **Upcoming**: Future tasks
- **Overdue**: Past due tasks
