---
name: handoff
description: End an arc of work in this chat and continue in a fresh chat from a short handoff note. Use when the user types /handoff, or agrees when you suggest starting fresh.
argument-hint: "What will the next chat work on?"
---

# Hand off to a fresh chat

A fresh chat starts with a clean context, so it needs what matters written
down, not this chat's history.

1. Check that decisions and plans that must last are in the repo's docs, or
   in the session folder if they shouldn't be committed. Fill any gaps there,
   not in the note.
2. Write a short handoff note to `handoff.md` in the session folder's `files/`,
   or in `$TMPDIR` if there's no session folder. If the user said what the next
   chat will work on, focus the note on that. Link to files rather than
   copying them. Cover:
   - the goal, and where things stand;
   - open items, including this chat's todo list, and who's waiting on what;
   - uncommitted changes, and the branches or worktrees work is on;
   - nested chats that aren't finished, with their links. The next chat
     takes each over: it moves it into its own session with `move_session`,
     and sends it "From <its title>: report back to <its link> from now on.";
   - background agents still running, and the files they'll write;
   - anything learned the hard way that no file records.
3. Tell the user in a few lines what this chat did, and what the note says is next.
4. Give the user one line to paste into a new chat: "Read <the note's absolute
   path>, follow the links you need, and take over the nested chats it lists.
   Then wait for me." He starts that chat himself, so he can choose its model,
   effort and context window. The session tools can't set the last two.
5. Remind him to archive this chat only once its background agents have
   finished and the new chat has taken over its nested chats, since archiving
   it archives them too.
