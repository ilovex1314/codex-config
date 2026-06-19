#!/usr/bin/env node
import fs from "node:fs";

const file = process.argv[2];
if (!file) {
  console.error("Usage: validate-lesson-data.mjs <lesson-data.json>");
  process.exit(2);
}

const data = JSON.parse(fs.readFileSync(file, "utf8"));
const lessons = data.lessons ?? data.lessonPages ?? [];
const failures = [];

for (const lesson of lessons) {
  const modules = lesson.modules ?? lesson.conceptModules ?? [];
  const concepts = new Set(modules.map((module) => module.concept));
  const questions = lesson.questions ?? [];
  const reviewAdvice = lesson.reviewAdvice ?? data.reviewAdvice ?? {};

  if (!lesson.id || !lesson.path) failures.push("lesson missing id/path");
  if (modules.length < 3) failures.push(`${lesson.id}: expected at least 3 concept modules`);
  if (questions.length < 4) failures.push(`${lesson.id}: expected at least 4 questions`);

  for (const question of questions) {
    if (!concepts.has(question.concept)) {
      failures.push(`${lesson.id}: question ${question.id} references missing concept ${question.concept}`);
    }
  }

  for (const concept of concepts) {
    if (!reviewAdvice[concept]) {
      failures.push(`${lesson.id}: missing review advice for ${concept}`);
    }
  }
}

if (failures.length) {
  console.error(failures.join("\n"));
  process.exit(1);
}

console.log(`validated ${lessons.length} lesson(s)`);
