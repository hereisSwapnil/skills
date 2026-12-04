---
name: mac-mole-cleanup
description: >-
  Safely cleans and optimizes macOS disk space using Mole (`mo` / `mole`).
  Use when the user asks to clean their Mac, free disk space, run Mole
  (`github.com/tw93/mole`), or preview caches, build artifacts, and installers
  with an approval checklist and before/after visual summary.
---

# Mac Cleanup with Mole (`mo`)

Clean macOS caches, old project artifacts, and installers using [Mole](https://github.com/tw93/mole), with mandatory per-item approval before any deletion and a visual before/after impact summary.

## Prerequisites

Verify `mo` is installed and capture baseline disk space:

```bash
which mo || brew install mole
df -h / && df -k /
```

## Workflow

### 1. Dry-Run Discovery (Read-Only)

Run all dry-run scans first. Never delete anything in this phase.

- `mo clean --dry-run` — scans user caches, browser caches, dev tool caches, and app leftovers (non-interactive; may take 1–2 minutes).
- `mo optimize --dry-run` — previews DNS, Finder, QuickLook, and LaunchServices refreshes.
- `mo purge --dry-run` — scans old project artifacts (`node_modules`, `Pods`, `venv`, `build`, `.next`). Opens a TUI; send `q` once totals appear.
- `mo installer --dry-run` — scans `.dmg`/`.zip`/`.pkg` installers in `~/Downloads`. Opens a TUI; send `q` once items appear.

### 2. Present Approval Checklist

Use `ask_question` with `is_multi_select: true` so the user gets a clickable checklist for each category. Keep labels short: **Category Name + Exact Size | Impact**.

See [Checklist & Summary Template](./references/checklist-and-summary.md) for the standard category descriptions, risk levels, and impact lines.

> [!CAUTION]
> Do **not** run `mo clean`, `mo purge`, or `mo installer` without explicit user approval. If the user unchecks specific `mo clean` categories, add their paths to `~/.config/mole/whitelist` before running `mo clean`.

### 3. Execute Approved Actions

Run only what the user approved:

1. **System Optimization (`mo optimize`)** — non-interactive; refreshes DNS, QuickLook, Icon services, and LaunchServices.
2. **Main Cleanup (`mo clean`)** — if prompted `System caches need sudo. Enter continue, Space skip:`, send Space (` `) unless the user wants to run sudo interactively.
3. **Installers (`mo installer`)** — interactive TUI: send `a` (Select All, or select approved items), then `Enter` to review, then `Enter` to confirm deletion.
4. **Project Artifacts (`mo purge`)** — interactive TUI (pre-selects stale artifacts): send `Enter` to review, then `Enter` to confirm removal.

### 4. Verify & Present Visual Summary

Capture post-cleanup disk space:

```bash
df -h / && df -k /
```

Present a concise visual summary using the format in [Checklist & Summary Template](./references/checklist-and-summary.md):
- Before / After / Total Freed table (from `df -k /` and Mole totals)
- ASCII capacity bar (`Before` vs `After`)
- Per-item breakdown with exact space freed and real-world impact
