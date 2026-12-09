```markdown
<!-- LAB_QUESTION
type: multiple-choice
question: "What does `kubectl rollout restart` do?"
options:
  - "Replaces the pods gradually — new pods start before old ones terminate"
  - "Deletes every pod in the namespace immediately"
  - "Reloads the Kubernetes API server configuration"
correct: 0
explanation: "A rolling restart keeps the application available throughout."
-->
```

Several right answers? Make `correct` a **list** — the learner gets checkboxes and
"Select all that apply", and must tick all of them and nothing else:

```markdown
<!-- LAB_QUESTION
type: multiple-choice
question: "Which of these does Grail store?"
options:
  - "Logs"
  - "Spans"
  - "Container images"
correct: [0, 1]
explanation: "Grail stores observability data — logs, spans, metrics, events — not artifacts."
-->
```
