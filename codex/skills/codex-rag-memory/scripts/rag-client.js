#!/usr/bin/env node
import fs from "node:fs/promises";
import path from "node:path";

const baseUrl = process.env.RAG_SERVER_URL ?? "http://127.0.0.1:4318";
const [command, ...args] = process.argv.slice(2);

if (!command) {
  usage();
  process.exit(1);
}

try {
  if (command === "context") {
    const query = args.join(" ").trim();
    assertText(query, "Usage: rag-client.js context <query>");
    const result = await post("/context", { query });
    console.log(result.context ?? JSON.stringify(result, null, 2));
  } else if (command === "search") {
    const query = args.join(" ").trim();
    assertText(query, "Usage: rag-client.js search <query>");
    const result = await post("/search", { query });
    console.log(JSON.stringify(result, null, 2));
  } else if (command === "review") {
    const filePath = args[0];
    assertText(filePath, "Usage: rag-client.js review <markdown-file>");
    const payload = await markdownPayload(filePath);
    const result = await post("/review", payload);
    console.log(JSON.stringify(result, null, 2));
  } else if (command === "ingest") {
    const filePath = args[0];
    assertText(filePath, "Usage: rag-client.js ingest <markdown-file>");
    const payload = await markdownPayload(filePath);
    const result = await post("/ingest/text", payload);
    console.log(JSON.stringify(result, null, 2));
  } else if (command === "record") {
    const flags = parseFlags(args);
    const contentFile = flags.contentFile ?? flags["content-file"];
    const content = contentFile ? await fs.readFile(path.resolve(contentFile), "utf8") : flags.content ?? await readStdin();
    assertText(flags.title, "Usage: rag-client.js record --title <title> --content <content>");
    assertText(content, "Usage: rag-client.js record --title <title> --content <content>");
    const result = await post("/ingest/text", {
      title: flags.title,
      source: flags.source ?? "codex-summary",
      project: flags.project ?? "study-rag",
      tags: flags.tags ? flags.tags.split(",").map((tag) => tag.trim()).filter(Boolean) : ["codex-memory"],
      content
    });
    console.log(JSON.stringify(result, null, 2));
  } else {
    usage();
    process.exit(1);
  }
} catch (error) {
  console.error(error instanceof Error ? error.message : String(error));
  process.exit(1);
}

async function post(route, body) {
  const response = await fetch(`${baseUrl}${route}`, {
    method: "POST",
    headers: { "content-type": "application/json" },
    body: JSON.stringify(body)
  });
  const text = await response.text();
  const payload = text ? JSON.parse(text) : {};
  if (!response.ok) {
    throw new Error(JSON.stringify(payload, null, 2));
  }
  return payload;
}

async function markdownPayload(filePath) {
  const raw = await fs.readFile(path.resolve(filePath), "utf8");
  const match = raw.match(/^---\r?\n([\s\S]*?)\r?\n---\r?\n?([\s\S]*)$/);
  const frontmatter = match ? parseFrontmatter(match[1]) : {};
  const content = match ? match[2] : raw;
  return {
    title: frontmatter.title ?? path.basename(filePath, ".md"),
    source: frontmatter.source ?? "codex-summary",
    project: frontmatter.project,
    tags: frontmatter.tags ?? [],
    createdAt: frontmatter.createdAt,
    content
  };
}

function parseFrontmatter(input) {
  const result = {};
  for (const line of input.split(/\r?\n/)) {
    const separator = line.indexOf(":");
    if (separator === -1) continue;
    const key = line.slice(0, separator).trim();
    const value = line.slice(separator + 1).trim();
    if (key === "tags") {
      result.tags = value.replace(/^\[|\]$/g, "").split(",").map((tag) => tag.trim().replace(/^"|"$/g, "")).filter(Boolean);
    } else {
      result[key] = value.replace(/^"|"$/g, "");
    }
  }
  return result;
}

function parseFlags(args) {
  const flags = {};
  for (let index = 0; index < args.length; index += 1) {
    const arg = args[index];
    if (!arg.startsWith("--")) continue;
    const key = arg.slice(2);
    const value = args[index + 1];
    if (value && !value.startsWith("--")) {
      flags[key] = value;
      index += 1;
    } else {
      flags[key] = "true";
    }
  }
  return flags;
}

async function readStdin() {
  if (process.stdin.isTTY) {
    return "";
  }
  const chunks = [];
  for await (const chunk of process.stdin) {
    chunks.push(Buffer.from(chunk));
  }
  return Buffer.concat(chunks).toString("utf8").trim();
}

function assertText(value, message) {
  if (!value || !String(value).trim()) {
    throw new Error(message);
  }
}

function usage() {
  console.error("Usage: rag-client.js <context|search|review|ingest|record> <query-or-file>");
  console.error("Record examples:");
  console.error("  rag-client.js record --title <title> --content <content>");
  console.error("  rag-client.js record --title <title> --content-file <utf8-file>");
}
