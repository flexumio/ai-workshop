# CLI Examples

Run all commands from the project root (`ai-training/`).

---

## Headless Mode — Default Output

```bash
claude -p "Tell me a programming joke in Ukrainian. 2 lines max."
```

---

## Headless Mode — JSON Output

```bash
claude -p "Return a JSON object: {joke: string, language: 'uk', funny_level: 1-10}" --output-format json | jq -r '.result'
```

---

## Loop — Recurring Tasks

Run these inside a Claude Code session using the `/loop` command.

Vibe check — random fun feedback (every 1 minute):
```
/loop 1m Read slides.md. Pick one random slide. Rate it 1-10 with a short witty one-liner in Ukrainian. 2 lines max, be funny.
```
