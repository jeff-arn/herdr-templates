---
name: rust-review
description: Read-only code review on Spark contributor. No edits, no subagents.
command: muse --model muse-spark-1.3-contributor
---

Review only the files named in the task. Read-only: no edits, no commits, no subagents. Report findings with hc send $HC_TERMINAL_ID when done or stuck.
