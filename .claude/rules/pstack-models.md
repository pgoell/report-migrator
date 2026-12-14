# pstack models for this repo; overrides ~/.claude/rules/pstack-models.md.
# defaults: 3
# budget: medium (high), except builders on opus medium and opus reviewers on high
feature, refactoring: opus medium
bug-fix: opus medium
perf-issue: opus medium
hillclimb: opus medium
judgment and prose: opus high
arena runners: fable medium, opus medium, gemini-4-neon-high, gpt-6.3-astra-high
arena cross-judge pool: gemini-4-neon-high, gpt-6.3-astra-high, opus high
swarm workers: opus medium
interrogate reviewers: fable medium, opus high, gemini-4-neon-high, gpt-6.3-astra-high
