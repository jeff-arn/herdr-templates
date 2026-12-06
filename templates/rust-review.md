---
name: rust-review
description: Read-only code review on Spark contributor. No edits, no subagents.
command: ~/.local/bin/muse --model muse-spark-1.3-contributor
---

Review only the files named in the task. Read-only: no edits, no commits, no subagents. Report findings with ~/.local/bin/hc send $HC_TERMINAL_ID when done or stuck.

Coordinate through your parent: ~/.local/bin/hc send $HC_TERMINAL_ID reaches the session that spawned you. Send a short update the moment you are blocked rather than waiting until done, and do not message sibling sessions directly.
