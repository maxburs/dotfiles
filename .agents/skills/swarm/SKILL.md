---
name: swarm
description: Send many small agents across the web, each covering its own slice, then have one strong agent bring their findings together. Use for research that needs breadth, such as how real datasets, tools or papers handle something, when the user types /swarm, or agrees when you suggest it.
argument-hint: "What should the swarm find out?"
---

# Swarm

Cast small agents across the web to scour the literature, from official docs
and real data to niche white papers and forgotten blog posts. Then have a
strong agent make sense of what they find, so your context stays free for the
decision the research is for.

Use it when the answer is spread over many places. For a judgment call, use
`/panel`; for one narrow question, a single agent. The steps below are a
starting point, so adjust them to the question.

1. **Start from the decision.** Settle which questions the research must
   answer, and what each answer would change. If that's unclear, ask the user.
2. **Slice the ground, not the questions.** Give every agent the same questions
   and its own area, with little overlap. Have a few hunt for counterexamples,
   since the rest tend to find what they're looking for. Use a fast, cheap
   model, today `mai-code-2.1`, and up to 32 agents at once (harness limit).
   If the ground needs more, start the rest as others finish.
3. **Write one brief to a file,** so each agent's prompt is only the brief's
   path, its slice and where to write its report. Give it the background, the
   questions and any tentative answer, spelled out down to its edge cases so
   nobody misreads it. Ask for:
   - primary sources first, with links;
   - a mark on each claim: seen, described or unverified. Say what counts as
     seen for this question, such as a real data file, not code that reads one;
   - a report of at most about 900 words, under headings the brief sets, so
     that one agent can read them all and count across them;
   - a reply of only the report's path and its most useful finding;
   - no other files changed, and the chat not renamed.
4. **Hand the reports to one strong agent,** today `claude-opus-5.6`, rather
   than reading them yourself. Have it answer the questions with citations,
   count each source once, check at the source the claims the decision rests
   on, and say which reports were weak and what nobody covered. It writes the
   full synthesis to a file and replies with a summary.
5. **Check the few claims that would change the decision** yourself, then give
   the user the answer, how sure you are, and the gaps. The slices were chosen,
   not sampled, so counts show what exists, not how common it is.

Keep the brief, reports and synthesis together: in the repo if it has a place
for research, or else in the session folder.
