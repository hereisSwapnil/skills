---
name: mac-mole-cleanup
description: >-
  Dynamically analyzes macOS disk usage and cleans space using Mole (`mo`).
  Use when the user asks to clean their Mac, free disk space, run Mole
  (`github.com/tw93/mole`), or preview caches, build artifacts, and installers
  with a dynamic approval checklist and before/after visual summary.
---

# Mac Cleanup with Mole (`mo`)

Dynamically inspect macOS caches, project artifacts, installers, and large space consumers using [Mole](https://github.com/tw93/mole), build a **custom approval checklist from live scan results**, and present a visual before/after summary.

## Prerequisites

Verify `mo` is installed and capture baseline disk space:

```bash
which mo || brew install mole
df -h / && df -k /
```

## Workflow

### 1. Live Discovery & Analysis (Read-Only)

Run all dry-run scans first to see what actually exists on this Mac right now. Never delete anything in this phase.

- `mo clean --dry-run` — scans caches, logs, and leftovers; writes exact file breakdown to `~/.config/mole/clean-list.txt`.
- `mo purge --dry-run` — scans old project artifacts (`node_modules`, `Pods`, `venv`, `build`, `.next`). Opens a TUI; send `q` once loaded and read the discovered projects/sizes.
- `mo installer --dry-run` — scans `.dmg`/`.zip`/`.pkg` installers in `~/Downloads`. Opens a TUI; send `q` once loaded if items appear.
- `mo optimize --dry-run` — previews system optimizations (DNS, Finder, QuickLook, LaunchServices).

### 2. Build Dynamic Approval Checklist (No Hardcoded Options)

Analyze the live outputs from Step 1 (including `~/.config/mole/clean-list.txt` if needed) and **dynamically generate** `ask_question` (`is_multi_select: true`) options:

- **Skip empty (`0 B`) categories** — only include items actually found on this Mac.
- **Name specific findings** — mention the real apps, dev tools, installers, or top projects discovered (e.g., `Chrome & VS Code Caches (4.2 GB)` or `Old Projects: GlowScore, Pod Bar (3.74 GB)`).
- **Attach tailored impact** — explain what breaking/rebuilding happens for *each* specific option using short words.

See [Checklist & Summary Guide](./references/checklist-and-summary.md) for the dynamic formatting rules and impact examples.

> [!CAUTION]
> Do **not** run `mo clean`, `mo purge`, or `mo installer` without explicit user approval. If the user approves only a subset:
> - For `mo clean`: temporarily add unapproved paths to `~/.config/mole/whitelist` (or restore afterward).
> - For `mo purge` / `mo installer`: toggle only approved items in the TUI before confirming.

### 3. Execute Approved Actions

Run only what the user approved:

1. **System Optimization (`mo optimize`)** — non-interactive; refreshes DNS, QuickLook, Icon services, and LaunchServices.
2. **Main Cleanup (`mo clean`)** — if prompted `System caches need sudo. Enter continue, Space skip:`, send Space (` `) unless the user wants to run sudo interactively.
3. **Installers (`mo installer`)** — interactive TUI: select approved items (`Space` or `a`), then `Enter` to review, then `Enter` to confirm.
4. **Project Artifacts (`mo purge`)** — interactive TUI: keep/toggle approved projects, then `Enter` to review, then `Enter` to confirm.

### 4. Verify & Present Visual Summary

Capture post-cleanup disk space:

```bash
df -h / && df -k /
```

Present a concise visual summary using [Checklist & Summary Guide](./references/checklist-and-summary.md):
- Before / After / Net Freed table (from `df -k /` and Mole totals)
- ASCII capacity bar (`Before` vs `After`)
- Per-item breakdown of what was actually removed and its real-world impact
