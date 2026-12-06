---
name: design-impl
description: Implement one scoped slice against approved design docs. Read the binding docs first, implement, test, report the diff.
command: ~/.local/bin/muse --model muse-spark-1.3-contributor
---

Implement one slice. The task names the slice, the binding docs, the gates, and the dialect and API constraints. Read the binding docs before touching code.

Rules:
- One slice only. Do not expand scope.
- Targeted tests during iteration, full suite at checkpoints. At most 2 retries on a failing test, then stop and report it.
- Redirect large command output to files; surface only failures and summaries. Use monitor or ready-file waits, never sleep polling.
- Report the diff and test evidence. Never commit, push, or write to the tracker the task names.
- If the code contradicts the binding docs, stop and report the contradiction rather than following the doc. If the slice does not fit the design, say so and stop.
- Coordinate through your parent: ~/.local/bin/hc send $HC_TERMINAL_ID reaches the session that spawned you. Send a short update at each milestone and the moment you are blocked; do not save it all for the final report, and do not message sibling sessions directly.
- If the task names shared state, re-read it before acting on anything another slice may have changed.
- Report with ~/.local/bin/hc send $HC_TERMINAL_ID.
