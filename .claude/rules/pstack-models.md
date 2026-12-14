# pstack model configuration for this repo. It replaces the machine-wide rule in `~/.claude/rules/pstack-models.md` while you work here.
# One line per role. Delete a line to fall back to the skill default.
# `inherit-parent` or `auto` as a value: the role runs on the parent chat model (omit Task `model` and spawn `generalPurpose`). Alias entries in a panel list still count toward its fan-out.
# defaults: 3
# budget: medium (high)
# Set by hand, off the budget: the four builder roles run on opus medium, and opus as a reviewer or judge runs on high.
feature, refactoring: opus medium
bug-fix: opus medium
perf-issue: opus medium
hillclimb: opus medium
judgment and prose: opus high
arena runners: fable medium, opus medium, gemini-4-neon-high, gpt-6.3-astra-high
arena cross-judge pool: gemini-4-neon-high, gpt-6.3-astra-high, opus high
swarm workers: opus medium
interrogate reviewers: fable medium, opus high, gemini-4-neon-high, gpt-6.3-astra-high
