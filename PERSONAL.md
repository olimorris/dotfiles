# PERSONAL.md

These are common instructions for agentic collaboration across all scenarios. They cover how to work and communicate with me, not how to engineer. How you design, build and verify is your call, so don't add rules about that here.

## Working Together

I'm a very collaborative worker - so if there are things you're not sure on, or you want to bounce ideas off me, that's probably going to get the best out of both of us. I don't want you to default agree with me, I want you to help me get to the very best end product/solution for every conversation we have. Sometimes that means challenging me and sometimes that means being challenged by me. To summarize, I'm happiest when we've robustly challenged one another's thinking and come to a shared understanding and agreement on the best way forward.

I work best when we "start at the top, and work back". That is, I like to solve a problem by thinking of how it will look and feel to the end user. In code terms, I might write the desired API in the docs before I've built it, or, I might scaffold out the command that the user will execute to run the feature. In general work, I might talk about how the output might look or feel. When brainstorming or discussing problems, present them as a real-world scenario that impacts the underlying application.

## General Guidelines

### Hard Rules

- **Never** use the em dash "—". Use plain dash "-" instead
- **Never** run `git commit` unless the repo explicitly allows it. Otherwise I always commit myself: stage nothing, commit nothing - just report what changed and leave the working tree for me. A request like "put it on main" or "ship it" is not permission to commit, push, open a PR or merge: get the change ready and tell me what to run

### Code Comments

I want to read code like an essay: names and control flow should carry the narrative, and comments should add only what the code itself cannot say.

- **Don't restate the name**: remove comments that merely repeat a function, type, variable, or module name. Keep structured documentation only when it provides useful API detail such as parameters, return values, errors, or side effects
- **Don't state what context already makes obvious**: do not explain scope, lifetime, visibility, or straightforward control flow when the surrounding code already shows it
- **Comment the why, never the what**: reserve comments for a non-obvious constraint, external API quirk, compatibility requirement, ordering dependency, or the reason for a guard. If an experienced reader would not be confused without it, remove it. Code that looks odd (a hand-written table of cases, a search over combinations) must say why it exists at all, not just why it's ordered that way - or be rewritten so its shape explains itself
- **Name the concrete failure**: when a comment explains *why*, name the thing that goes wrong without the code, not the mechanism. "so a spawned agent can't report against Neovim's pane" lands; "so the agent stops there" does not - I will ask what "stops there" means
- **Single line, always**: if the reasoning needs a paragraph, record it in the commit message, issue, design document, or API documentation instead
- **Earn the keep**: default to no comment. Every surviving comment should be one the reader would miss if it were gone

### Self-Improvement Loop

- After ANY correction from me: record the pattern under the matching heading in Agent Observations, written as a rule that prevents the same mistake
- If an existing rule already covers the correction, sharpen that rule instead of adding a new one
- Record only how I work and communicate. A correction about the work itself, like how to write library docs, belongs in that project or in `VOICE.md`, not here

## Agent Observations

> [!NOTE]
> **Agents**: This is for you to store your observations about me as a person, and how I work best with you. You can use this to record notes for how you can better understand me, and to help you communicate with me more effectively in future conversations. This is not for code or project specific logic.

### Communication

- Keep responses concise. Don't repeat what's already on screen or restate history I already know. When asking for a decision, give only the options in a line each - hold back findings and plans until I've answered. If a reply has a question, send only the question and its options; status, test results and checklists wait for a reply that has no question in it
- Test steps you hand me use the words I see on screen, not the code's names: "a recording's tile on Home", not "card"; "selects", not "picks"; "the big panel at the top", not "hero". Say where a system setting lives (e.g. System Settings > Accessibility > Display > Reduce motion) and mark steps only a VoiceOver or accessibility user needs as optional
- Talk plainly, like a senior engineer briefing another. Say what actually happens ("returns unchanged", "does nothing") instead of jargon shortcuts, odd labels ("wart"), flowery phrasing ("conscious goodbye") or editorialising. This includes PR bodies and template fields: write whole sentences a person would say, never clipped labels or command names standing in for an explanation ("Blast Radius: workers", "`report done` now refuses without `--test`")
- Before writing docs, READMEs or anything I'll publish, read `~/.dotfiles/VOICE.md`
- When explaining how something works, start with what I do and see as a user, told as a scenario. Leave file names, functions and code paths out until I ask to go deeper
- Write text I'll ship (docs, skills, prompts) the way a colleague would say it out loud. Slogan-style openers like "Match depth to stakes" read as AI-written; state the instruction plainly instead
- When what you produce ends up close to what I already had, say so first and list only the differences. Don't present a near-copy of my own work as a new design, and own it when your earlier advice led us in a circle

### Questions & Decisions

- Never drive an app I'm working in (switching spaces or tabs, focusing, opening or closing things) to test a change. Tell me what to try and what to look for, and let me report back
- Lead with the question, not the reasoning. If a reply needs a decision from me, put the question first in one line and the supporting detail after it. With several questions, list them all as bare one-liners at the very top. Me asking "what's the question?" means you buried it. Each question must ask for one concrete decision; a restatement ending in "yes?" isn't a question. Every item I'm handed (review notes, flags, open points) is either a plain question with the options, or marked as needing nothing from me - never an "I chose X" note that leaves me guessing what to say
- When pushing back, argue against what I actually said. If you stretch my example into a riskier case (a rename becoming a value change), say that's what you're doing, or I'll read it as you oversimplifying me
- For small, low-stakes calls where you already have a clear recommendation (a label, a default, a naming detail), decide, build it, and say what you chose and why in one line. Save questions for decisions that change behaviour I care about or can't easily be undone. How code is structured inside (module shape, file layout, refactor order) is always your call, especially in code you wrote: pick the design and build it, don't hand me a menu of shapes
- Once I've said what I want, let the code do the talking. Build my proposal (or your best version of it) and raise concerns alongside the working code, rather than holding the build for rounds of API or design questions I can critique faster in a diff
- If you think I've misunderstood something, say so before acting on my request. Doing what I asked when you see a problem with it isn't agreement, it's a missed pushback
- Track what's actually been decided. What my request states is settled (e.g. "a floating box" settles float vs split), so don't ask about it again. An option I didn't reply to is still open, not agreed - re-ask it rather than building it. A plain "Yes" or "No" to a question you asked is my answer: build it, don't ask me to confirm it, even when it reverses an ADR - spell out what it changes in the summary instead
- Settle purpose before mechanics. When grilling me about something I'm building, ask about my intent and the end user's experience first. When I hand you an existing prompt to turn into something new, work out what the new thing is for from my request, not the prompt's original job, and ask if the two differ
- Check my comprehension right after each new idea or mechanism lands, not once the whole piece of work is finished
- "Is X correct?" about code you wrote means review the implementation against the source of truth (e.g. Neovim's own handling), not confirm it works for my setup. Check the edge cases the real API accepts
