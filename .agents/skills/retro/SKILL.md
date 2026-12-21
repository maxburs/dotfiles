---
name: retro
description: Look back at how recent work went, in this repo and in the users's agent setup, and propose changes to the repo, to the skills and instructions in his dotfiles, and to how he works. Use when the user types /retro, or agrees when you suggest one.
argument-hint: "Anything in particular to look at?"
---

# Retrospective

Find what slowed the work down or went wrong, and propose the smallest changes
that would prevent it next time. The user decides what changes.

1. Take the scope from what the user typed after the command. By default, look at
   the work in this repo since the last retro, which the session history will
   show. If there wasn't one, or it was more than two weeks ago, look at the
   last two weeks, and ask before going further back.
2. Gather evidence rather than impressions:
   - the user's messages: corrections, requests he had to repeat, things he had to
     explain twice. These are the strongest signal.
   - the sessions, including subagents and nested chats: errors, retries,
     long waits, re-reading after compaction, wrong guesses;
   - git history and CI runs: reverts, fix-up commits, failures found late;
   - the repo's instructions and docs, and the instructions and skills in
     `~/.agents`: what was followed, ignored or contradicted.

   Write it down as a brief in the session folder: the repo, the dates, and
   excerpts with the session and turn, commit or file they came from. Note
   any evidence you couldn't get.
3. Give a `/panel` the brief and step 4's list, and do your own pass while it
   works.
4. Look for:
   - checks: a mistake a test, lint or type check could have caught, or a
     check that exists but doesn't run;
   - instructions and skills that are missing, unclear, ignored, contradict
     each other, no longer apply, or change nothing;
   - information that was hard to find, or only lived in chat;
   - slow or expensive steps, and waits that didn't need to happen;
   - how the work was split: context lost to compaction, or work that should
     have had its own chat;
   - the user's part: where a different request, or an earlier decision, would
     have saved time.
5. Propose changes, most important first. Keep only what traces to evidence
   and will still matter in a few months. For each, say what happened, citing
   the evidence, what to change, and where:
   - this repo, for what only applies here;
   - the user's dotfiles (`~/.agents`), for what applies to all his repos;
   - feedback for the user.

   Prefer a check to an instruction, and rewording or cutting to adding:
   instructions load into every chat. Write the full report to the session
   folder. In chat, give the repo and the dates it covers, so the next retro
   can find where this one stopped, then every proposal as a numbered
   one-line list.
6. Make the changes the user approves. Commit changes to the repo the way it
   usually commits; leave changes to `~/.agents` uncommitted for him to
   review.
