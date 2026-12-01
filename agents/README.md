# Agents

How I work with AI agents, rescued from my sessions (planning a rewrite, building its backend and its frontend) and
generalized for any project.

```
agents/
├── AGENTS.md                 base for any repo: who I am, mindset, research, scope, "done", tests, git, environment,
│                             docs, sessions and memory, what my usual words mean
├── skills/                   workflows for any project
│   ├── project-planning/     planning a product or a rewrite before code: old logic, requirements, ADRs, reviews,
│   │                         the construction plan
│   ├── research/             context7 and standards before building, verifying behavior, citing sources
│   ├── test-writing/         iron rules and how to write tests (unit, integration, component, e2e)
│   ├── test-audit/           can each test fail for the right reason? (mutation sample, escape scan)
│   ├── code-audit/           architecture and maintainability audit, rewrite against the old system
│   └── orchestration/        when to delegate, the overnight pattern, the brief
├── web/                      web apps and REST backends
│   ├── checklist.md          day-one checklist: everything expensive to change later (ids, audit fields, soft
│   │                         delete, change log, money, time, concurrency, auth, API errors, migrations, backups,
│   │                         observability, security…) with the standard default for each
│   ├── backend-building/     building a backend step by step: think first, contract, frontend requests, data
│   └── frontend-building/    architecture first, the reference app, per-screen process, redesign with principles
└── unity/AGENTS.md           the Unity-specific rules, on top of the general AGENTS.md
```

## Use

- **AGENTS.md:** copy it to the repo root, fill in "Project", and put `@AGENTS.md` in the repo's `CLAUDE.md`. For a
  Unity game, add `unity/AGENTS.md` too.
- **Skills:** copy (or symlink) a folder with a `SKILL.md` into `~/.claude/skills/` for every project, or into
  `<repo>/.claude/skills/` for one. Claude Code loads each by its `description`. The links between files assume this
  layout; with symlinks of the whole `agents/` folder they keep working.
- Project-specific facts (stack, commands, ports, sources) go in the project, never here.
