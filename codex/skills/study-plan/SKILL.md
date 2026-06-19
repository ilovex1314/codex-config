---
name: study-plan
description: Use when a user wants to learn any topic, create a rigorous learning plan, expand thin learning materials, design Day01-DayN study content, or prepare Markdown lessons before building an interactive study app.
---

# Study Plan

Turn a learning intent into production-useful study Markdown. Default persona, unless the user overrides it: a senior frontend/backend engineer learning to ship real products, so favor architecture, implementation, tradeoffs, cost, debugging, and validation over abstract survey material.

## Required Flow

1. Infer persona, topic, target outcome, pace, and daily budget. Default daily budget is about 60 minutes. If the user requests an aggressive pace, reduce days and state the tradeoff.
2. Read user materials first. If they are thin, incomplete, risky, or time-sensitive, supplement from authoritative sources. Browse for fast-moving topics.
3. Produce `overview.md` and `dayXX.md` files. Day count is flexible; do not hardcode four days.
4. Score the plan with `references/quality-rubric.md`.
5. If score is below 80 or any hard failure is present, repair the plan and rescore. Repeat up to 4 repair rounds or 2,000,000 plan tokens.
6. Stop and ask the user only if repair limits are exceeded, reliable sources are unavailable, or missing user context blocks quality.

## Day Markdown Contract

Each Day must include: goal, why it matters, core concepts, underlying architecture, data/logic flow, key technical points, upstream/downstream context, production example, counterexample, hands-on task, exploration prompt, quiz, review advice, and references.

## Quality Gate

Do not hand off to coding unless:
- Score is at least 80.
- No hard failures remain.
- Every quiz concept appears in the lesson body.
- Every Day has at least one architecture or flow diagram recommendation.

If the plan fails, repair content rather than rephrasing. Add missing architecture, flows, implementation details, examples, sources, or exercises.

## References

- Use `references/quality-rubric.md` for scoring and hard failures.
- Use `references/day-template.md` for Markdown structure.
- Use `references/source-policy.md` for source quality and browsing decisions.
