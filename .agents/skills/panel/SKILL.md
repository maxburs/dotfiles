---
name: panel
description: Put the same question to fresh reviewers from several model families in parallel, check what they find, and merge it, noting who found what. Use for designs, plans, approach reviews and retros, when the user types /panel, asks for other models' takes, or agrees when you suggest it.
argument-hint: "What should the panel look at?"
---

# Panel

Models from different families miss different things, and a fresh reviewer
isn't anchored by this chat's context. A panel costs three extra agents, so
use it for decisions that matter, not routine changes.

1. Write one prompt for all of them:
   - the question, and who the result is for;
   - the sources, pasted in full or as paths they can read;
   - what to return: concrete findings with evidence, in a set number of
     words.

   Leave out your own view, so their takes stay independent. Check the prompt
   holds no placeholders before sending it.
2. Start them in the background, in parallel: a fresh instance of the
   strongest Claude, GPT and Gemini models available, unless the user names
   others. Today that's `claude-opus-5.5`, `gpt-6.3-astra` and
   `gemini-4-carbon`. Use a read-only agent type unless they need to run
   things, and tell them not to rename the chat.
3. Do your own pass while they work.
4. Check each finding against the sources. Drop what doesn't hold, flag what
   you couldn't check, and say if a reviewer returned nothing useful.
5. Merge everything into one table: the finding, who found it, and what to
   do about it. Agreement across families is a good sign, but a checked
   finding from one reviewer counts as much.
6. If the user wants to go further, send each reviewer the merged table, without
   who found what, for one more round.
