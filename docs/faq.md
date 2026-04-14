# FAQ

### Do I need a Claude Code or Cowork subscription?
Yes. The framework is free and open-source, but the AI that runs inside it needs one of those. Check the current pricing at claude.com.

### Is this only for software engineers?
No. It works for any technical persona — software, hardware, EE, mech, bio, data, ML, devops, etc. For fully non-technical roles the LeetCode and coding-interview pieces won't apply, but the resume coherence / persona / skill-mastery logic still works.

### How is this different from just asking ChatGPT to help me prep?
Persistence. The mentor remembers your full history — every study session, every mock interview score, which skills you've mastered, which ones you gaslight yourself about. One-off conversations can't do that.

### Will my data leave my machine?
Your state files and resume stay in your local folder. When you talk to the mentor, the relevant context (CLAUDE.md + state files + what you type) is sent to Anthropic the same way any other Claude conversation is. If that matters to you, review Anthropic's data handling policies before using.

### Can I share the same repo with a friend?
The repo itself yes, but you each want your own `state/` and `resume/`. Easiest: each of you clones separately and keeps your own working copy.

### Can two people use one fork together?
Not well — the state files assume one user. If you really want to, create one folder per person (`state-alex/`, `state-sam/`) and tell the mentor which one to use at the start of each session.

### What if the mentor makes something up?
Fix the state file directly and tell it what it got wrong. The state files are yours; the AI serves them, not the other way around.

### How long does the whole thing take?
Phases 1–4 take a single ~60-minute session if you move quickly. Phase 5 (skill mastery) takes as long as it takes — could be weeks, could be months, depends on your starting point and how much time per week you have. Most people report feeling "interview-ready" 30–60 focused hours after starting the skill map, plus the 10–15 hours on LeetCode.

### The mentor told me my resume was bad. Is that actually true?
Probably. Ask it for the specific reasons, push back on any you disagree with, and fix what's fixable. You can always re-run Phase 2 after a rewrite.

### I want to contribute improvements.
Open a PR or an issue. Especially useful: prompts that produce measurably better mock interviews, personas the skill map doesn't handle well, and edge cases where the mentor goes off-track.
