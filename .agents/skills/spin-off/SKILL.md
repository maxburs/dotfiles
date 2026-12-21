---
name: spin-off
description: Spin off a piece of work, such as one pull request, into a nested chat that the user talks to directly, while this chat keeps track of it. Use when the user types /spin-off, or agrees when you suggest it.
argument-hint: "What should the new chat deliver?"
---

# Spin off a chat

User wants to steer this piece of work himself, in its own chat, while this
chat keeps the whole picture.

1. Take the scope from what the user typed after the command. If it's unclear,
   propose in one line what the new chat delivers, such as a pull request, and
   what it leaves alone. Wait for the user before creating it.
2. Write a brief the new chat can start from cold, without this chat's
   history:
   - the goal, and what done looks like;
   - decisions already made and why, linking the files that hold them;
   - constraints and conventions it won't find in the repo's instructions;
   - what's been tried or ruled out;
   - the reporting-back paragraph below, with this chat's link from
     `get_current_session`.
3. Create the chat with `create_session`, with a short title. Leave `model`
   unset, so it gets this chat's model, effort and context window. If it will
   change files, set `workspace` to the repo and `worktree: true`, so it
   doesn't collide with other chats. A worktree doesn't get uncommitted
   changes; if it needs some, ask the user before committing them.
4. Add it to the todo list, and give the user its link in one line.

End the brief with this paragraph:

> the user will talk to you directly. When you're done, or need something from the
> coordinating chat, send it one message with `send_message` (session:
> <this chat's link>), starting "From <your title> (<your link from
> `get_current_session`>):". Say what you delivered and where it is, such as
> a branch, commits or a pull request, with links, and anything it should
> know. Messages arrive only when that chat is idle, and don't say who sent
> them, so always name yourself. Don't rename any chat.

When the chat reports back, or the user says it's done, read its transcript with
`get_session_context` if the report leaves gaps. Then update the todo list,
and tell the user what changed and what needs him.
