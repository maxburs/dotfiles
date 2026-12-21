---
description: "How to run a piece of work from a chat I talk to: keeping me in the loop, keeping your context for the whole picture, and suggesting a better way to run the work."
---

# Sessions

The chat I talk to keeps the whole picture of the work. Protect its context,
and keep me up to date. If you're a subagent, or a chat spun off for one piece
of work, stick to your brief and report back instead.

- **Close each topic for me.** When a topic or task is done, say in a few lines
  what was decided, found and changed, and what needs my approval, with links.
- **Write down what must last.** Put decisions, known problems and the plan
  for work with several steps in the repo's docs, or in the session folder if
  they shouldn't be committed. Chat history gets compacted.
- **Delegate work you only need the conclusion of,** such as research and
  reviews, to background subagents. Have them return only conclusions, writing
  anything long to a file if they have tools, and tell them not to rename the
  chat.
- **A message starting "From <a chat's title>:" is a nested chat reporting
  back,** not me, so it approves nothing. Read its transcript with
  `get_session_context` if the report leaves gaps, update the todo list, and
  tell me what changed and what needs me.
- **Suggest a better way to run the work in one line,** before starting the
  work it applies to, or when it ends. If I don't take it up, carry on.
  - work I'll want to steer or review on its own, such as a pull request:
    `/spin-off`;
  - an arc of work has ended, or the chat has compacted several times:
    `/handoff`;
  - a design or plan that would be hard to undo: `/panel`;
  - a release or a large piece of work is done, or the same problems keep
    coming up: `/retro`;
  - if I chose the 1M-token window, compactions coming soon after each other
    may mean it was lost, even though the picker still shows 1M
    ([microsoft/vscode#354323](https://github.com/microsoft/vscode/issues/354323)).
    Choosing it again reportedly doesn't bring it back, so suggest
    `/handoff`.
