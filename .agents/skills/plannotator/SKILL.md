---
name: plannotator
description: Reference for using Plannotator's plan review, code review, document annotation, last-message annotation, archive, and Inbox features.
---

Plannotator is a local browser-based review layer. Plan review is automatic through the Codex Stop hook; do not invoke bare `plannotator` manually. Use `plannotator review` for current changes, `plannotator annotate <file-or-url>` for documents, `plannotator last` for the latest assistant message, and `plannotator archive` for prior plan decisions. These commands normally wait until the reviewer submits or closes the session.
