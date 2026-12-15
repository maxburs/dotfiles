---
description: "Use before showing me any draft that people will read after this session: PR descriptions, code comments, Markdown for a repo, wiki or my notes, and emails, messages or bug reports for me to send. Applies even when another skill does the writing."
---

# Writing

A durable document is anything people will read after this session ends: a PR
description, code comments, a Markdown doc in a repo, a wiki or my notes, or an
email, message or bug report you draft for me to send. It counts even inside a
chat reply, and when another skill (such as `not-our-fault-e2e`) has you write
it. Your own chat replies and scratch notes such as plans or to-do lists don't.

Have a fresh reader critique or revise it's prose and content:

1. Gather the facts and write the draft yourself. If the document already
   exists, start from its current text and keep my wording unless it's wrong—or
   I've asked you to change it.
2. Start a background subagent on `gemini-4-carbon`. Paste into its prompt the
   draft, the source it describes (diff, work items; excerpt what's long), who
   will read it, and any preferences I've stated for that kind of document.
3. Gemini can re-write or suggest edits. Tell it to use no tools, not even for a
   repo's required reading, and to ask you about claims it can't check.
4. Apply the points you agree with, and check every factual change, including
   deletions, against the source. Look up its questions there too; fix what's
   wrong, and answer in the draft what readers would also ask.
5. Review at most 3 times, with lower limits for less importing writing. For
   another round, send the same subagent the revised draft and your answers.
   Stop early if you reject the remaining points.

Skip this for trivial edits like typo fixes.

When you show me the draft, say how many review rounds it had, or why you
skipped review.
