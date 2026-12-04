# Dynamic Checklist & Visual Summary Guide

## 1. Dynamic Checklist Rules (Not Hardcoded)

Never copy-paste a static list of options. Build each `ask_question` (`is_multi_select: true`) option directly from the live `--dry-run` scan and `~/.config/mole/clean-list.txt`:

1. **Omit `0 B` items** (e.g., if no installers were found, do not show an Installer option).
2. **Group by what was actually found** with real names and exact sizes:
   - Format: `<Specific Findings> (<Exact Size>) | Impact: <Short Impact>`
   - Examples of dynamic options:
     - `(Recommended) Chrome & Slack Caches (4.1 GB) | Impact: Safe, reloads web assets, keeps logins`
     - `(Recommended) Xcode & Android Studio Caches (3.2 GB) | Impact: Safe, re-indexes/downloads on next build`
     - `Old Projects: GlowScore, socalbid.lol, bare (3.74 GB) | Impact: Must run npm/pod/pip install to run them again`
     - `Downloads Installers: Presentify.dmg, PodBar.zip (36 MB) | Impact: Deletes installer files, keeps installed apps`
     - `(Recommended) System Optimize (0 B) | Impact: Safe, refreshes DNS, Finder icons & QuickLook`
3. **Split large categories** if one app or project dominates (e.g., if Xcode DerivedData is 10 GB on its own, make it its own checkbox so the user can approve/skip it independently).

---

## 2. Visual Summary Template

Use this structure in the final response after verifying with `df -h /` and `df -k /`:

```markdown
### Disk Impact Summary

| Metric | Before | After | Change |
| :--- | :---: | :---: | :---: |
| **Available Space** | `XX GiB` | `YY GiB` | **`+ZZ GiB` freed** |
| **Disk Used (%)** | `XX%` | `YY%` | **`-N%`** |

Before: [███████░░░░░░░░░░░░░] XX% used
After:  [█████░░░░░░░░░░░░░░░] YY% used

### Breakdown & Impact
- **<Executed Item 1>** — `<X.XX GB>` freed *(<specific impact>)*
- **<Executed Item 2>** — `<X.XX GB>` freed *(<specific impact>)*
```
