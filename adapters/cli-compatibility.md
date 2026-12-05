# CLI compatibility matrix

The skill core follows the Agent Skills `SKILL.md` convention. A shared folder is portable only among clients that implement that convention; discovery paths and invocation syntax differ. Verify current vendor documentation when installing into a newly released client.

| Client | Project discovery path | Typical invocation / discovery |
|---|---|---|
| Claude Code | `.claude/skills/specforge/SKILL.md` | `/specforge` or natural language |
| OpenAI Codex CLI | `.agents/skills/specforge/SKILL.md` | `$specforge` or natural language |
| Cursor | `.cursor/skills/` or `.agents/skills/` | `/` in Agent chat or automatic matching |
| Gemini CLI | `.gemini/skills/` or `.agents/skills/` | Natural language / skill activation |
| GitHub Copilot | `.github/skills/` (also some surfaces accept `.agents/skills/`) | Natural language / skill picker |
| OpenCode | `.opencode/skills/` or `.agents/skills/` depending on version/config | Skill mention / native command |
| Antigravity | `.agent/skills/` | Agent mode / natural language |

This matrix is a practical guide, not a guarantee for every version or product surface. Some clients accept shared `.agents/skills`; others require a vendor-specific folder. Use the installer to copy the same canonical skill into the selected destination. Avoid maintaining divergent copies.

## Portability boundary

Portable: Markdown instructions, YAML frontmatter (`name`, `description`), relative references, templates, architecture profiles, checklists.

Not automatically portable: slash-command syntax, subagent APIs, hooks, permission controls, MCP setup, filesystem sandboxing, tool names, context limits, and execution approval flows. The skill must inspect capabilities and degrade gracefully. Security guarantees require host-enforced permissions/CI, not prose alone.
