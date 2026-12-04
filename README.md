# Agent Skills

A collection of reusable, production-ready **Agent Skills** compatible with Antigravity, Claude Code, Cursor, Codex, and any agent supporting the `SKILL.md` standard.

## Quick Install

### Option 1: `npx skills` (Recommended if Node.js is installed)

```bash
# Install all skills globally
npx skills add hereisSwapnil/skills -g

# Install a specific skill globally
npx skills add hereisSwapnil/skills --skill mac-mole-cleanup -g
```

### Option 2: `install.sh` (Zero dependencies)

```bash
# Install all skills into ~/.agents/skills (default)
curl -fsSL https://raw.githubusercontent.com/hereisSwapnil/skills/main/install.sh | bash -s -- --all

# Install a specific skill
curl -fsSL https://raw.githubusercontent.com/hereisSwapnil/skills/main/install.sh | bash -s -- mac-mole-cleanup

# List available skills
curl -fsSL https://raw.githubusercontent.com/hereisSwapnil/skills/main/install.sh | bash -s -- --list
```

#### Install Targets (`--target` / `--dir`)

| Flag                          | Destination               | Best For                                                                     |
| :---------------------------- | :------------------------ | :--------------------------------------------------------------------------- |
| `--target agents` *(default)* | `~/.agents/skills`        | Shared across agents (`npx skills`, Claude Code, Cursor, Codex, Antigravity) |
| `--target gemini`             | `~/.gemini/config/skills` | Antigravity global skills                                                    |
| `--target project`            | `./.agents/skills`        | Current workspace / project only                                             |
| `--dir <path>`                | Custom path               | Any custom skills directory                                                  |

---

## Available Skills

| Skill                                           | Description                                                                                                     | Last Updated |
| :---------------------------------------------- | :-------------------------------------------------------------------------------------------------------------- | :----------- |
| [mac-mole-cleanup](./mac-mole-cleanup/SKILL.md) | Safe macOS disk cleanup and optimization using Mole (`mo`) with per-item approval checklist and visual summary. | 2026-12-04   |

---

## Skill Structure

Each skill lives in its own directory at the root of this repository and follows the conventions in [AGENTS.md](./AGENTS.md):

```text
<skill-name>/
├── SKILL.md          # Required: YAML frontmatter + step-by-step workflow
├── references/       # Optional: deep-dive docs, specs, or checklists
├── scripts/          # Optional: reusable shell/python helpers
├── examples/         # Optional: reference implementations or sample outputs
└── resources/        # Optional: templates, schemas, or static assets
```

## License

[MIT](./LICENSE)
