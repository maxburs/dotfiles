# Agent instructions and skills

These load in every repo: `~/.agents` links here.

## What to do when

| When | Do |
|---|---|
| Long work, if you want fewer compactions | Choose the 1M-token window in the model picker before the first message. It costs more credits once the context grows. |
| Work you'll want to steer yourself, such as a pull request | `/spin-off`: a nested chat you talk to directly, which this chat keeps track of. |
| An arc of work ends, or the chat keeps compacting | `/handoff`, then start a new chat and paste the line it gives you. |
| Trying another approach without losing this one | `/fork` copies the chat. Both chats then work on the same files. |
| Reviewing a branch | `/branch-review` |
| A design or plan that would be hard to undo | `/panel`: fresh Claude, GPT and Gemini reviewers, merged with who found what. |
| Research spread over many places, such as how real datasets write units | `/swarm`: many small agents with an area each, then a strong one that brings their findings together. |
| Stress-testing a plan | `/grilling` |
| A release or a large piece of work is done, or work feels slow | `/retro`: proposes changes to the repo, to these skills and instructions, and to how you work. |
| An agent suggests one of these | Say yes, type the command, or ignore it. |

If you chose the 1M-token window and the chat starts compacting every few
minutes, it may have lost the window, though the picker still shows 1M
([microsoft/vscode#354323](https://github.com/microsoft/vscode/issues/354323)).
Choosing it again reportedly doesn't help, so use `/handoff`.

## What's here

- **Instructions** in [instructions/](instructions/):
  - `sessions`: keeps the chat you talk to free for the whole picture: it
    sends research and reviews to subagents, writes decisions to files, sums
    up each finished topic for you, and suggests the skills above when they
    fit. Loads in every chat.
  - `writing-review`: has a fresh reviewer check prose before you see it.
    Loads in every chat.
  - `agent-files`: keeps files for agents short. Loads only when one is edited.
  - `javascript`, `javascript-testing`, `typescript`: style guides, for those
    files only.
- **Skills** in [skills/](skills/): `spin-off`, `handoff`, `panel`, `swarm`,
  `retro`, `branch-review`, `codebase-design` and `find-skills` live here.
  Skills installed from elsewhere are listed in [../.gitignore](../.gitignore).
