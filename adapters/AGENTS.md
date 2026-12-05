# Repository-level agent instructions (optional)

Use this file only if the user wants project-wide SDD enforcement. Keep it short and point to `.agents/skills/specforge/SKILL.md` for the full workflow.

- Follow the approved `.specs/` constitution, feature specifications, architecture plans, contracts, and task records as the project's source of truth.
- Do not implement a feature before its specification, technical plan, and task are approved.
- Do not weaken, delete, skip, or rewrite tests merely to obtain a passing result.
- Run the repository's actual lint, typecheck, contract, unit, integration, and end-to-end checks as applicable; report exact evidence.
- Preserve existing user changes. Never claim a command, test, security control, or deployment succeeded unless verified.
- Ask before destructive operations, external publication, production deployment, paid services, or handling secrets.
