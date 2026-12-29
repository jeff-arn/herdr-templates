# herdr-templates

Agent templates for herdr-core (`hc`), the terminal runtime that runs coding
agents in persistent terminals. Each template is a Markdown file with YAML
frontmatter (`name`, `description`, `command` including the model); the body
supplies instructions, and herdr combines the body with your task into the
first message.

Design rule: a template prescribes the contract (what counts as done, what
evidence is required, what is forbidden, how to report) and leaves the
investigation open. It never tells the agent what it will find. If the
template disagrees with what the agent finds, what it finds wins, and the
agent notes the discrepancy in its report. The task carries the instance
(project, binding docs, gates, enumerated set); the body carries the
workflow. Project-specific templates (rust-migration, rust-coordinator,
wow-ui, wow-addon-leg) keep their specifics because the specifics are the
value.

## Templates

| Template | Model | What it does |
| --- | --- | --- |
| `rust-migration` | `muse-wonder-full-1.0` | One JEF ticket per session for the azeroth-server Rust migration. Reads `HANDOFF.md` and Linear, stops at the ticket boundary, updates the handoff and ticket. |
| `rust-review` | `muse-spark-1.3` | Read-only code review. No edits, no subagents. |
| `rust-coordinator` | `muse-spark-1.3` | Coordinates the migration: spawns one `rust-migration` session per ticket, waits, verifies the handoff, moves to the next. Serial and ticket-driven; prefer `coordinator` for new work. |
| `coordinator` | `muse-spark-1.3` | Coordinates one goal by federating slices to the matching template. Serial over shared state, parallel over independent slices; parent verifies and owns the tracker. |
| `bug-burndown` | `muse-spark-1.3` | Coordinates a tracked bug queue to empty: parallel read-only triage, serial shared-rig reproductions, then verified single-writer fixes; parent owns local commits and tracker. |
| `wow-ui` | `muse-ember-1.1` | Drives the WoW 1.12.1 client UI and evaluates what it shows, with tiered screenshots. |
| `deep-research` | `muse-wonder-full-1.0` | Answers one research question through map, investigate, judge, synthesize. Spark children, citations only from inspected sources. |
| `milestone-fanout` | `muse-spark-1.3` | Decomposes one milestone into parallel implementation and verification children; parent reviews every diff and batches commits. |
| `design-impl` | `muse-spark-1.3` | Implements one scoped slice against approved design docs. |
| `wow-addon-leg` | `muse-wonder-full-1.0` | One addon work leg in wow-custom-client: implement the Lua slice, run the repo gates, smoke-test at three resolutions. |
| `eval-bench` | `muse-spark-1.3` | Evaluates an enumerated set one item at a time and assembles a pass/fail matrix. |
| `evidence-slice` | `muse-spark-1.3` | Verifies one behavior against the real source and returns structured evidence. Read-only. |
| `screenshot-review` | `muse-ember-1.1` | Reviews already-captured screenshots against specific questions. No client interaction. |
| `reproduction-worker` | `muse-spark-1.3` | Reproduces one defect via the real product path and returns the smallest repeatable scenario with sanitized evidence. Never fixes. |
| `review-verifier` | `muse-spark-1.3` | Verifies one proposed change read-only against its acceptance criteria, running the named checks. Returns PASS, FAIL, or NEEDS CLARIFICATION. |
| `release-worker` | `muse-spark-1.3` | Executes one author-defined release path: gates, then local package/tag only when requested. Never publishes. |
| `docs-worker` | `muse-ember-1.1` | Updates one documentation set from verified code and runs the named doc checks, reporting each source-to-doc change. |
| `project-manager` | `muse-spark-1.3` | Standing observer and tracker steward for one multi-agent project: surveys lanes, state docs, repo, and tracker; keeps a plain-English digest; when granted, maintains the tracker's human-readable layer (summary comments, project updates, field hygiene, batch grouping). Verdicts stay with the parent. |

## Install

```sh
git clone https://github.com/jeff-arn/herdr-templates.git
cd herdr-templates
./install.sh
hc templates
```

`install.sh` copies `templates/*.md` into `~/.config/herdr-core/templates`.
Edit the repo, not the installed copies; after pulling, re-run `./install.sh`.

## Prerequisites

Template commands resolve `muse` and `hc` via `$HOME/.local/bin`, the
default install location for both binaries. If yours live elsewhere,
symlink them there or adjust the `command` frontmatter and the `hc`
invocations in the bodies.

`herdr-core` spawns template commands with its own `PATH`, not your
shell's. If a launch fails with `muse: command not found`, the core's
environment predates your `PATH` setup (common for cores started at
login on macOS). Check with `hc exec sh -c 'command -v muse'`; if it
is empty, put `$HOME/.local/bin` on your login `PATH` (e.g.
`~/.zprofile`) and refresh the core from a normal terminal outside
Herdr with `hc server restart --fresh`. Running programs keep running.

## Launch

```sh
# One migration ticket, on the machine hosting the repo (here: nautilus)
hc run --bg --on nautilus --cwd ~/Programming/azeroth-server --name rust-JEF-xxx --label ticket=JEF-xxx rust-migration "JEF-xxx ..."

# The coordinator, same machine
hc run --bg --on nautilus --cwd ~/Programming/azeroth-server --name rust-coordinator --keep rust-coordinator "Coordinate the Rust migration, starting with the next open JEF ticket."

# A read-only review
hc run --bg --name review rust-review "Review only src/x.rs"

# A WoW client UI check, on the machine with the client (here: atlas)
hc run --bg --cwd ~ --name wow-ui-xxx wow-ui "<task, naming bench or droplet and the UI check>"

# A research question
hc run --bg --name research-xxx deep-research "<question>"

# A goal, federated to the matching template per slice
hc run --bg --name coord-xxx --keep coordinator "<goal or Linear reference, naming state location, concurrency limit, and candidate child templates>"

# A tracked bug queue, triaged on a shared rig then fixed serially
hc run --bg --name burndown-xxx --keep bug-burndown "<tracker queue, naming repo, state location, rig and gates, oracle, and child templates>"

# A milestone, decomposed in parallel
hc run --bg --name milestone-xxx --keep milestone-fanout "<milestone>"

# One design slice
hc run --bg --name impl-xxx design-impl "<slice, naming the binding docs and gates>"

# One addon leg, on the machine with the client repo (here: atlas)
hc run --bg --on atlas --cwd ~/wow-custom-client --name addon-xxx wow-addon-leg "<leg>"

# An evaluation set
hc run --bg --name eval-xxx --keep eval-bench "<set to evaluate>"

# One behavior to verify
hc run --bg --name evidence-xxx evidence-slice "<behavior and its source>"

# A screenshot set to judge
hc run --bg --name shots-xxx screenshot-review "<capture set and questions>"

# One defect to reproduce through the real product path
hc run --bg --name repro-xxx reproduction-worker "<defect report, naming build, clone, rig, and attempt budget>"

# One proposed change to verify against its acceptance criteria
hc run --bg --name verify-xxx review-verifier "<diff or commit range, naming criteria and exact checks>"

# One author-defined release path, local artifacts only
hc run --bg --name release-xxx release-worker "<release docs/script, naming version, gates, and artifacts>"

# One documentation set to bring back in line with the code
hc run --bg --name docs-xxx docs-worker "<doc set, naming governing source and doc checks>"
```

Adapt the machine names, paths, and the repo in the templates to your own setup.
