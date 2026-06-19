---
name: study-learning-workflow
description: Use when a user wants an end-to-end learning workflow from a topic or study materials to a learning plan and an interactive React TypeScript study app.
---

# Study Learning Workflow

Orchestrate `study-plan` and `study-coding`. The user should be able to ask for a learning topic once and receive both rigorous study Markdown and an interactive learning app.

## Flow

1. Use `study-plan` to infer persona, create `overview.md` and flexible `Day01-DayN` plans, score quality, and repair until score >= 80 with no hard failures.
2. Use `study-coding` to convert approved Markdown into typed data and React + TypeScript pages.
3. If coding discovers content defects, return to `study-plan`; if it discovers engineering defects, repair in coding.
4. Stop after 4 repair rounds or 2,000,000 tokens in either phase and ask the user whether to add context or continue.

## State To Track

Track persona, topic, pace, daily minutes, day count, plan score, plan repair rounds, hard failures, Markdown files, TS data files, route map, coding repair rounds, verification results, source lookup count, image generation count, and token/cost proxy.

## Final Report

Report the topic, persona, day count, expected daily time, plan score, repair rounds, generated files, verification commands, source usage, image usage, and any remaining risk.

If precise token usage is unavailable, report proxy metrics: files read/written, web lookups, repair rounds, tests run, build run, and generated image count.
