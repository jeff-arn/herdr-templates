# herdr-templates

Agent templates for herdr-core (`hc`), the terminal runtime that runs coding
agents in persistent terminals. Each template is a Markdown file with YAML
frontmatter (`name`, `description`, `command` including the model); the body
supplies instructions, and herdr combines the body with your task into the
first message.

## Templates

| Template | Model | What it does |
| --- | --- | --- |
| `rust-migration` | `muse-wonder-full-1.0` | One JEF ticket per session for the azeroth-server Rust migration. Reads `HANDOFF.md` and Linear, stops at the ticket boundary, updates the handoff and ticket. |
| `rust-review` | `muse-spark-1.3-contributor` | Read-only code review. No edits, no subagents. |
| `rust-coordinator` | `muse-spark-1.3-contributor` | Coordinates the migration: spawns one `rust-migration` session per ticket, waits, verifies the handoff, moves to the next. |
| `wow-ui` | `muse-ember-1.0-contributor` | Drives the WoW 1.12.1 client UI and evaluates what it shows, with tiered screenshots. |

## Install

```sh
git clone https://github.com/jeff-arn/herdr-templates.git
cd herdr-templates
./install.sh
hc templates
```

`install.sh` copies `templates/*.md` into `~/.config/herdr-core/templates`.
Edit the repo, not the installed copies; after pulling, re-run `./install.sh`.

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
```

Adapt the machine names, paths, and the repo in the templates to your own setup.
