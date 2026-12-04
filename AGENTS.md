# Skills Authoring Rules (`skills/`)

Every directory directly under `skills/` is a self-contained, production-ready
agent skill.

## Required Skill Structure

```text
skills/<skill-name>/
├── SKILL.md          # Required: YAML frontmatter + concise procedural guide
├── references/       # Optional: Detailed docs, specs, checklists, manuals
├── scripts/          # Optional: Executable helper scripts and utilities
├── examples/         # Optional: Reference implementations or sample outputs
└── resources/        # Optional: Templates, schemas, or static assets
```

- `<skill-name>` must be **lowercase and hyphenated** (e.g., `android-di-setup`).
- Do **not** place loose `.md` files directly inside `skills/` (except
  `AGENTS.md` and `README.md`). Every skill must live in its own folder.

## `SKILL.md` Requirements

1. **YAML Frontmatter (Required)**:
   - `name`: Must match the `<skill-name>` directory name.
   - `description`: Third-person summary of **what** the skill does and **when**
     an agent should activate it. This is the primary trigger used for
     progressive disclosure.

   ```yaml
   ---
   name: my-skill-name
   description: >-
     Guides [task/workflow]. Use when the user asks to [specific trigger
     scenarios or keywords].
   ---
   ```

2. **Progressive Disclosure**:
   - Keep `SKILL.md` concise and action-oriented (target under ~200 lines).
   - Offload deep reference material, long tables, or exhaustive rules to
     `references/*.md` and link to them with relative Markdown links
     (e.g., `[Architecture Guide](./references/architecture.md)`).

3. **Executable Helpers & Validation**:
   - Place repeatable commands or automation in `scripts/` and reference them
     from `SKILL.md`.
   - Include a **Verification / Validation** section explaining how the agent
     confirms the workflow succeeded.

4. **No Generic Fluff**:
   - Do not repeat general programming advice the agent already knows. Focus on
     opinionated workflows, project conventions, edge cases, and exact steps.

## Catalog Maintenance

Whenever a skill is created, renamed, or substantially updated:
- Update the **Skill Catalog** table in [skills/README.md](./README.md) with
  its name, link to `SKILL.md`, source `raw/` origin (if applicable), and a
  one-line summary.
