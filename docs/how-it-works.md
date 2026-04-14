# How it works

A slightly deeper look for people who want to understand or customize the system.

---

## The architecture

There are really just three moving parts:

1. **`CLAUDE.md`** at the repo root. Claude Code auto-loads it when you run `claude` from this directory. It defines the mentor's philosophy, the six-phase flow, tone, and — critically — the rule that state files in `state/` are the single source of truth.

2. **`state/`** — plain markdown files that hold persistent memory between sessions.

3. **Your resume** in `resume/` — the input everything else is anchored to.

The mentor reads the state files at the start of every session, decides which phase you're in, and picks up accordingly. When a session produces anything meaningful (new assessment, new mastery level, completed mock interview), the mentor writes it back to state. That's it. The whole system is just "the AI + a living set of markdown files."

---

## Why markdown, not a database

Three reasons:

1. **You can read it.** At any time you can open `state/skills.md` and see exactly what the mentor thinks you know. No mystery state, no black box.
2. **You can edit it.** If the mentor misread something, fix the file. Next session the mentor picks up the correction.
3. **It's portable.** If Claude Code or Cowork ever disappoints you, your entire learning history is a folder of markdown. Take it anywhere.

---

## The six phases, in slightly more detail

### Phase 1 — Kickoff
The goal is to understand the person before touching the resume. Without this context, resume feedback is generic. A 22-year-old new grad with zero constraints and a 40-year veteran pivoting industries both need different advice even if the resume looks similar.

### Phase 2 — Resume review
Honest, specific, and grounded in what you said in Phase 1. The output is written, so you can see it, revise your resume, and come back for a second pass.

### Phase 3 — Persona check
The step most people skip. The question isn't "is my resume good at selling this persona?" — it's "is this persona actually the right one for me right now?" Sometimes the answer is no, and that reframe is the most valuable thing this whole repo does.

### Phase 4 — Skill map
Three layers: foundational, persona-specific, resume-defensible. The layers matter because they interview at different rates. Foundational is asked in almost every interview. Resume-defensible is asked in the deep-dive interview. Persona-specific is what differentiates strong candidates from competent ones.

### Phase 5 — Study sessions
Ongoing. Each session moves one or two skills up the mastery scale. Assessment → teaching → drilling → debrief. The progress log creates a paper trail you can actually look at later.

### Phase 6 — Mock interviews
Realistic, in-character, honest debrief. Scored so you can see your trend over time. Frequency is up to you — some people do one every two weeks, some do one a day in the final stretch.

---

## Customizing

- **Change the tone.** Edit the "Tone" section of `CLAUDE.md`.
- **Add a new phase.** Add it to `CLAUDE.md`, then create a matching prompt in `prompts/` and (optionally) a state file in `state/`.
- **Change the mastery scale.** Edit `state/skills.md` and tell the mentor.
- **Use a different AI.** The architecture is portable — the state files are just markdown. Rename `CLAUDE.md` to whatever the other tool expects (e.g., `AGENTS.md`).

---

## Things that intentionally aren't here

- **A job board.** There are plenty of those. This repo is about becoming the kind of candidate who wins offers, not about finding listings.
- **A LeetCode grinder.** The philosophy is that 10–15 hours of focused LeetCode after Phases 1–5 is enough. If you want to grind 300 problems anyway, go for it — just do it on top of a solid foundation.
- **A "rewrite my resume for me" button.** The mentor will critique and suggest specific fixes, but the actual rewriting stays with you. Resumes you didn't write are resumes you can't defend.
