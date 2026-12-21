---
description: "Use before showing me any draft that people will read after this session: PR descriptions, code comments, Markdown for a repo, wiki or my notes, and emails, messages or bug reports for me to send. Applies even when another skill does the writing."
---

# Writing

Before you commit, post or show me text that people will read after this
session, have a fresh reader critique or revise its prose and content. That
includes drafts in chat replies and drafts another skill has you write, but not
your own chat replies or scratch notes, such as plans or to-do lists. Skip
review for trivial edits like typo fixes.

1. Gather the facts and write the draft yourself. If the document already
   exists, start from its current text and keep my wording unless it's wrong—or
   I've asked you to change it.
2. Start a background subagent on `gemini-4-carbon`. Paste into one
   prompt all of the task's drafts, the sources they describe (diff, work items;
   excerpt what's long), who will read them, and my preferences for each kind
   of document. Before sending, check that the prompt holds the actual drafts
   and sources, not placeholders or file paths. Tell the subagent to use no
   tools, not even for a repo's required reading, and to ask you about claims
   it can't check.
3. Apply the points you agree with, and check every factual change, including
   deletions, against the source. Look up its questions there too; fix what's
   wrong, and answer in the draft what readers would also ask.
4. Review again only if the content changed, not just the wording: send the
   same subagent the revised draft and your answers. Stop after 3 rounds for
   designs, specs and research, and 2 for anything else.

While it reviews, carry on with the rest of the task, if any. Finish the review
before you commit, post or show me the draft, then tell me how many rounds it
had, or why you skipped review.
