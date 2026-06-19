---
name: codex-rag-memory
description: 通过本地 study-rag server 为 Codex 检索和记录 RAG 记忆。用户说“搜索本地记忆”“查一下之前怎么做的”“基于历史总结回答”“记录到本地”“把这段上下文保存到本地”“把本轮结论入库”“审核这段总结”时使用。这个 skill 调用本地 server 的 /context、/search、/review、/ingest/text 接口，不在 skill 内实现检索、embedding 或模型生成。
---

# Codex RAG Memory

使用这个 skill 从本地 `study-rag` server 检索历史上下文，或把当前对话结论记录到本地知识库。

默认 server：

```txt
http://127.0.0.1:4318
```

可以通过环境变量覆盖：

```txt
RAG_SERVER_URL=http://127.0.0.1:4318
```

## 工作流

1. 当用户问题需要历史上下文时，调用 `scripts/rag-client.js context "<query>"`。
2. 读取返回的 Markdown context，把它作为回答前的背景证据。
3. 继续按 Codex 的方式回答，不要把检索结果原样大段复制给用户。
4. 当用户说“记录到本地”“把这段上下文保存到本地”或“把本轮结论入库”时，整理当前对话的关键背景、决策、结果、文件路径和后续动作，然后调用 `record`。
5. 维护类任务可以使用 `search`、`review` 或 `ingest`。

## 引用要求

只要答案使用了 `context` 或 `search` 返回的本地记忆，就必须在答案中标注引用来源。

推荐格式：

```md
引用来源：
- knowledge/codex-summaries/example.md
```

如果命中了多条来源，逐条列出。若没有命中本地记忆，要明确说明“未命中本地记忆”。如果只是把内容记录到本地、没有用历史内容回答，则不需要写引用来源。

## 命令

```bash
node scripts/rag-client.js context "之前 RAG demo 怎么规划的？"
node scripts/rag-client.js search "Codex skill"
node scripts/rag-client.js review knowledge/raw/new-summary.md
node scripts/rag-client.js ingest knowledge/raw/new-summary.md
node scripts/rag-client.js record --title "RAG demo 本地记忆测试" --project "study-rag" --tags "rag,codex-memory" --content "这里写要保存的上下文和结论。"
node scripts/rag-client.js record --title "RAG demo 本地记忆测试" --project "study-rag" --tags "rag,codex-memory" --content-file temp-memory.md
```

短文本可以用 `--content`。中文或长上下文建议优先用 `--content-file`，避免 Windows shell 编码问题。也可以从 stdin 写入：

```bash
echo "这里写要保存的上下文和结论。" | node scripts/rag-client.js record --title "RAG demo 本地记忆测试"
```

保持 skill 很薄。不要在这里实现 chunking、retrieval、embeddings 或 model generation；这些都属于本地 server。
