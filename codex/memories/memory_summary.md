v1

## User Profile

The user mainly works on Windows with projects under `G:\work` and uses Codex in a workflow-heavy way once a pattern proves useful. Two recurring task families stand out: a weekday Chinese AI learning brief with append-only automation memory, and `G:\work\study-rag` work that prefers repo-grounded explanations, runnable demos, and clean terminology boundaries for local-first RAG. They also use this memory repo as an operational handbook and expect proven procedures, failure shields, and authoritative ad-hoc notes to be preserved rather than rediscovered. For recurring synthesis, they want short high-signal outputs, first-party sources, and transferable methods over generic news recaps. For troubleshooting, they correct scope quickly and want the real failing surface identified early so the run moves toward a repair path instead of drifting through unrelated local projects. [ad-hoc note]

## User preferences

- When a request matches an established workflow, reuse the existing rubric first instead of treating it like a fresh one-off task.
- For the AI morning briefing, keep Chinese output, `3-5` items, and the stable fields: title, why it matters, key technology or method, how to learn or reproduce, source link, then a short learning route.
- For briefing selection, prefer first-party engineering posts and items with transferable methods, architecture, validation, or reproducible workflows; avoid generic news stacking.
- If the recent `24`-hour window is too thin for the briefing, widen to the last few days, then still cut back to a short high-signal set.
- For recurring briefing write-back, read `C:\Users\Administrator\.codex\automations\ai\memory.md` first and append the run note instead of overwriting it.
- For `study-rag` framework-learning work, default to a relation map plus a runnable Node.js demo tied to the repo instead of a concept-only explanation.
- When the user asks about `classify -> retrieve -> grade -> compose`, package boundaries, or mixed model/runtime/API-key terms, explain the workflow or layer split explicitly rather than leaving it implicit.
- When a Codex issue mentions usage or billing, confirm the exact product surface first, then prefer low-risk repair steps over a diagnosis-only answer.
- For Git work under `G:\work`, do not stall on push or submit steps when an SSH remote is already configured; use the SSH path directly. [ad-hoc note]

## General Tips

- Read [MEMORY.md](C:/Users/Administrator/.codex/memories/MEMORY.md) first for the current AI-briefing workflow, the Codex desktop diagnostics block, the `study-rag` framework-mapping block, and the `G:\work` Git SSH note.
- During consolidation, read `phase2_workspace_diff.md` first, then every extension `instructions.md`; `extensions/ad_hoc/instructions.md` makes its notes authoritative and requires `[ad-hoc note]` tagging in summaries.
- The authoritative automation-memory path for the recurring AI briefing is `C:\Users\Administrator\.codex\automations\ai\memory.md`.
- Use `Add-Content -Encoding UTF8` when appending the briefing run note to the automation memory file.
- For Codex desktop usage or billing failures on this host, start with `codex doctor`, then inspect WinHTTP or system proxy state, then use direct `curl.exe -I` checks to separate connectivity from UI-only failures.
- In `study-rag`, anchor explanations to `knowledge/*.md -> chunk -> MiniSearch -> /context -> Codex agent`; that route prevents generic RAG drift.
- In this PowerShell environment, `npm` may be unavailable; for verified Node runs, use the local entry points directly.
- If Git reports `detected dubious ownership` for a `G:\work` repo, add that path to the global `safe.directory` list before retrying. [ad-hoc note]

## What's in Memory

### G:\work

#### 2026-06-19

- AI morning briefing automation and automation-memory maintenance: AI morning briefing, Chinese briefing, learning-first, first-party sources, deployment simulation, LifeSciBench, Add-Content -Encoding UTF8
  - desc: Search this first for the recurring weekday briefing workflow under `cwd=G:\work`, including the stable Chinese output contract, first-party search flow, widened-window fallback, and append-only automation-memory write-back path.
  - learnings: The June 19 run refreshed the topic cluster around deployment simulation, benchmark design, agentic resource discovery, and delegation policy, and reinforced that the appended memory entry is the authoritative timestamp source for that briefing run.
- Codex desktop usage/billing diagnostics on Windows: Codex Desktop, usage/billing, codex doctor, WinHTTP, system proxy, 403 Forbidden, 421 Misdirected Request
  - desc: Use this when a Codex desktop usage or billing page fails under `cwd=G:\work`; it routes to the surface-clarification check, the validated connectivity and proxy triage path, and the browser-fallback caveat.
  - learnings: Confirm the failing surface before repo search, treat healthy `codex doctor` plus `curl.exe -I` responses as evidence against total outage, and do not count browser fallback as proof unless the profile is already logged into ChatGPT.

### G:\work\study-rag

#### 2026-06-11

- local-first RAG learning and framework mapping: study-rag, LangChain, LlamaIndex, LangGraph, framework-orchestration-node, classify -> retrieve -> grade -> compose, Ollama
  - desc: Use this for `cwd=G:\work\study-rag` when the user asks how external RAG or agent frameworks map onto the repo, wants the verified Node.js comparison demo, or needs local-LLM terminology untangled without losing repo context.
  - learnings: The verified demo lives under `examples/framework-orchestration-node`, `classify -> retrieve -> grade -> compose` is a common workflow pattern rather than a LangGraph requirement, and answers should start from the repo's own chain.

### Older Memory Topics

#### G:\work

- Git SSH push note and safe.directory reminder: SSH remote, push/submit, detected dubious ownership, git config --global --add safe.directory, study-rag
  - desc: Use this for `cwd=G:\work` Git push or submit work when an SSH remote is already configured, especially if Git blocks access because the repo owner context changed. [ad-hoc note]
