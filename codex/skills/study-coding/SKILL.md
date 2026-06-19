---
name: study-coding
description: Use when approved study Markdown needs to become a React TypeScript interactive learning app, when lesson Markdown must be converted into typed data, or when study pages need quizzes, review state, routes, and logic tests.
---

# Study Coding

Build the interactive app from an already qualified study plan. Do not invent knowledge content. If the plan is incomplete or inconsistent, return to `study-plan`.

## Input Gate

Proceed only when the plan has score >= 80, no hard failures, complete `overview.md` plus `dayXX.md` files, and every Day has concepts, architecture or flow, practice, quiz, and review.

## Required App Shape

- Default stack: React + TypeScript + Vite, pure frontend.
- Generate flexible `Day01-DayN`; do not hardcode four days.
- Each Day has independent routes such as `/day01/series`, `/day01/concepts`, `/day01/architecture`, `/day01/practice`, `/day01/review`.
- Shared series entrance marks the current Day active.
- Module tabs must click-scroll to the target section and keep active state synced.
- Review state uses localStorage and supports current attempt, retry, history, delete, export, score, weak concepts, and reinforcement advice.

## Data Contract

Create typed lesson data with lesson series, pages, concept modules, diagram specs, practice tasks, questions, and review advice. Validate:
- Markdown Day count equals TS lesson count.
- Every route maps to a rendered page.
- Every `question.concept` and review key exists in concept modules.
- Every Day has at least four questions and one review recommendation.

## Verification

Run logic tests and build. Do not run screenshot tests unless the user asks. Repair engineering failures up to 4 rounds or 2,000,000 coding tokens. If a failure is caused by content quality, return to `study-plan` instead of patching knowledge in the app.

## References

- Use `references/frontend-contract.md` for route, tab, and review requirements.
- Use `scripts/validate-lesson-data.mjs` when a project exposes JSON lesson data or an equivalent adapter.
