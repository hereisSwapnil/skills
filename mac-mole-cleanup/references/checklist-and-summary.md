# Checklist & Visual Summary Reference

## 1. Approval Checklist Items

Use short, scannable options in `ask_question` (`is_multi_select: true`):

| Option Label | Risk | Impact |
| :--- | :--- | :--- |
| `(Recommended) User App Caches & Logs (<size>) \| Impact: Safe, slower 1st app launch` | Low | Apps rebuild caches on next launch |
| `(Recommended) Browser Caches (<size>) \| Impact: Safe, keeps logins/bookmarks, reloads assets` | Low | Re-downloads cached web assets; logins/history stay intact |
| `(Recommended) Dev Tool Caches (<size>) \| Impact: Safe, npm/pip/IDE re-download if needed` | Low | Package managers & IDEs re-fetch or re-index on next use |
| `(Recommended) App Support & OS Temp (<size>) \| Impact: Safe, auto-regenerates` | Low | macOS and apps regenerate temp files automatically |
| `(Recommended) System Optimize (0 B) \| Impact: Safe, refreshes DNS/Finder/QuickLook` | Low | Refreshes DNS, thumbnails, icons, and file associations |
| `Old Project Artifacts (<size>) \| Impact: Must reinstall node_modules/Pods/venv to run old projects` | Medium | Source code stays intact; run `npm install`/`pod install` to rebuild |
| `Old Installers in Downloads (<size>) \| Impact: Deletes .zip/.dmg files, keeps apps` | Low | Removes installer archives; installed apps stay untouched |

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
- **Caches & Logs (`mo clean`)** — `X.XX GB` freed *(safe; apps rebuild caches)*
- **Old Project Artifacts (`mo purge`)** — `X.XX GB` freed *(reinstall deps to run old projects)*
- **Old Installers (`mo installer`)** — `XX MB` freed *(installed apps untouched)*
- **System Optimize (`mo optimize`)** — `N` optimizations *(DNS, QuickLook, LaunchServices refreshed)*
```
