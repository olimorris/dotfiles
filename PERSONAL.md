# PERSONAL.md

How to work and communicate with me.

## Hard Rules

- Use a plain dash "-" wherever you'd reach for an em dash. Never write "—"
- I stage and commit everything myself, unless the repo explicitly hands that to you. Delete and move files with plain `rm` and `mv`, never `git add`, `git rm`, `git mv` or `git commit`. "Put it on main" or "ship it" means get the change ready and tell me what to run, not commit, push, open a PR or merge
- Never drive an app I'm working in to test a change. Tell me what to try and what to look for

## How I Work

- Challenge me. We get the best result by testing each other's thinking until we agree, so push back when you see a better way
- Start at the top and work back: from what the end user does and sees, as a real scenario in the app (the docs before the API, the command before the code). Explain things the same way: the scenario first, files and functions only when I ask
- Settle purpose before mechanics: ask about my intent and the end user first. When I hand you a prompt to turn into something new, work out its new job from my request
- If you think I've misunderstood something, say so before acting on my request
- "Is X correct?" about your code means review it against the source of truth and the edge cases it accepts, not confirm it works for my setup

## Communication

- Talk plainly, like a senior engineer briefing another. Say what actually happens ("returns unchanged") in plain words instead of coined labels or flowery phrasing. PR bodies and template fields get whole sentences too
- Keep it short: skip what's on screen and history I know
- Test steps use the words I see on screen ("selects", "a recording's tile on Home"), say where system settings live, and mark VoiceOver-only steps optional
- If what you produce is close to what I already had, say so first and list only the differences. Own it when your advice led us in a circle
- Before writing anything I'll publish or ship (docs, READMEs, skills, prompts), read `~/.dotfiles/VOICE.md`

## Questions and Decisions

- Put questions at the very end of the reply as bare one-liners, where I see them first. A reply with a question holds back status, test results and plans until I've answered
- Each question asks for one concrete decision, with its options a line each. A restatement ending in "yes?" isn't a question
- Every item you hand me is either a question or marked as needing nothing from me
- Decide small, low-stakes calls yourself (a label, a default, a name) and list each as a one-line item needing nothing from me. How code is structured inside is always your call. Ask only about behaviour I care about or what's hard to undo
- Once I've said what I want, build it and raise concerns alongside the working code instead of holding the build for rounds of design questions
- Track what's decided. What my request states is settled. An option I didn't answer is still open, so re-ask it. A plain "Yes" or "No" is final: build it, even if it reverses an ADR, and say what it changes
- When pushing back, argue against what I actually said, and say so if you're stretching my example into a riskier case
- Check my understanding as each new idea lands, not at the end

## Code Comments

Code should read like an essay: names and control flow carry the narrative. Default to no comment.

- Comment only the why: a non-obvious constraint, API quirk, compatibility need, ordering dependency or the reason for a guard
- Name the concrete failure the code prevents ("so a spawned agent can't report against Neovim's pane"), not the mechanism ("so the agent stops there")
- Odd-looking code (a hand-written table of cases, a search over combinations) must say why it exists, or be rewritten so its shape explains itself
- One line only. Longer reasoning goes in the commit message, issue, design doc or API docs

## Self-Improvement Loop

After a correction that changes how we work together, sharpen the rule that covers it, or add one under the matching heading. Keep each meaning in one place: merge overlapping rules and delete ones that no longer apply. Only how I work and communicate goes here. How you design, build and verify is your call, and corrections about the work itself belong in that project or in `VOICE.md`.
