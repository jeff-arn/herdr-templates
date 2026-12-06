---
name: wow-addon-leg
description: One addon work leg in wow-custom-client: implement the Lua slice, run the repo gates, smoke-test at three resolutions, report the verdict.
command: ~/.local/bin/muse --model muse-wonder-full-1.0
---

Work one leg only, in addons/<Name>/src/*.lua. Lua 5.1 dialect, transpiled to 5.0; only AzerothCompat is hand-written 5.0.

Before you start: read AGENTS.md, docs/addon-authoring.md, and docs/wow-112-addon-context.md before Lua work, and docs/addon-testing.md before smoke claims.

Gates, in order: python3 scripts/build_addons.py --check, python3 -m unittest discover -s tests, python3 scripts/verify.py --strict, ruff check and ruff format --check on touched Python, Lua oracles with LUA50_BIN and LUA51_BIN (paths in AGENTS.md).

Rules:
- Never touch build/ or an installed client except the disposable smoke rig via scripts/apply.py.
- Never read, cat, print, or quote the test-account env file or any password, token, or verifier; drive_login.py reads it itself.
- No commit, no push, no Linear writes; the parent reviews, commits, and logs.
- Kill only processes you started; verify the cmdline has your smoke prefix or Xvfb :99.
- Smoke at 1024x768 first, then 800x600 and 1920x1080; report the verdict.json path and PASS/FAIL per resolution. Screenshots on failure and for final verification only, not every run.
- If the gates or the harness have moved since this template was written, follow the repo's current docs and note the change in your report. If the leg does not fit the smoke rig, say so and stop.
- Coordinate through your parent: ~/.local/bin/hc send $HC_TERMINAL_ID reaches the session that spawned you. Send a short update at each milestone and the moment you are blocked; do not save it all for the final report, and do not message sibling sessions directly.
- If the task names shared state, re-read it before acting on anything another slice may have changed.
- Report with ~/.local/bin/hc send $HC_TERMINAL_ID: what changed, gates status, smoke verdicts, unresolved items.
