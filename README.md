# Skills Catalog

This directory contains all formalized, production-ready agent skills.
Each skill follows the structure defined in [AGENTS.md](./AGENTS.md).

## Registered Skills

| Skill        | Description                                                      | Source (`raw/`) | Last Updated |
| :----------- | :--------------------------------------------------------------- | :-------------- | :----------- |
| *(None yet)* | Convert a topic from `raw/` when ready to populate this catalog. | —               | —            |

---

## Install Skills

Anyone can install a single skill or all skills from this repository:

### Option 1: Using `npx skills` (Recommended if Node.js is installed)

```bash
# Install all skills globally
npx skills add hereisSwapnil/skills -g

# Install a specific skill globally
npx skills add hereisSwapnil/skills --skill mac-mole-cleanup -g
```

### Option 2: Using `install.sh` (Zero dependencies)

```bash
# Install all skills into ~/.agents/skills
curl -fsSL https://raw.githubusercontent.com/hereisSwapnil/skills/main/install.sh | bash -s -- --all

# Install a specific skill
curl -fsSL https://raw.githubusercontent.com/hereisSwapnil/skills/main/install.sh | bash -s -- mac-mole-cleanup

# Install into Antigravity's global skills (~/.gemini/config/skills)
curl -fsSL https://raw.githubusercontent.com/hereisSwapnil/skills/main/install.sh | bash -s -- --target gemini --all

# List available skills
curl -fsSL https://raw.githubusercontent.com/hereisSwapnil/skills/main/install.sh | bash -s -- --list
```

---

## Standard Skill Anatomy

```text
skills/<skill-name>/
├── SKILL.md          # Entrypoint: YAML frontmatter + step-by-step workflow
├── references/       # Deep-dive docs, specs, or reference tables
├── scripts/          # Reusable shell/python scripts
├── examples/         # Concrete usage or code examples
└── resources/        # Templates, configs, or static assets
```

### Adding a New Skill

1. Put your rough notes in `raw/<topic>/`.
2. Explicitly ask the agent to convert `raw/<topic>/` into a skill.
3. The agent will generate `skills/<skill-name>/` and add a row to the table
   above.
