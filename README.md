# Master Your Resume

**A free, AI-powered interview mentor that lives in a folder on your computer.**

A companion to the [SOWER](https://www.youtube.com/@SowerVids) video on how to crush technical interviews. Clone this repo, drop in your resume, open the folder in [Claude Code](https://claude.com/claude-code) or Cowork, and you have an honest mentor who:

1. Reads your resume and tells you the truth about it
2. Figures out — with you — whether the persona your resume implies is the right persona
3. Maps out every skill you need to master to become excellent at that persona
4. Runs ongoing study sessions that remember where you left off
5. Gives you realistic mock interviews on demand

No accounts. No subscriptions. No data leaving your machine. Just a folder of markdown files and a mentor that picks up where you left off every time.

---

## The philosophy

Most interview advice tells you to grind LeetCode. This one does not.

The premise is simple: **your resume should tell one coherent story, and you should know every line on it at a mastery level.** If you can walk into a technical interview and defend every skill, every project, every bullet — nerves disappear, because you actually know the thing. LeetCode then becomes 10–15 hours of polish, not 300 hours of cope.

This repo holds you to that standard.

---

## Quick start

```bash
git clone https://github.com/SowerVids/master-your-resume.git
cd master-your-resume

# Drop your resume into resume/ (pdf, docx, md, or txt — doesn't matter)

# Then open the folder in Claude Code:
claude

# Or in Cowork: select this folder when prompted, and say "let's get started"
```

That's it. Your mentor reads `CLAUDE.md`, looks at what's in `resume/` and `state/`, and takes it from there.

See [GETTING_STARTED.md](GETTING_STARTED.md) for a slower walkthrough.

---

## What's in the box

```
master-your-resume/
├── CLAUDE.md            ← The mentor's brain. Auto-loaded by Claude Code.
├── README.md            ← You are here.
├── GETTING_STARTED.md   ← Walkthrough for first-time users.
├── resume/              ← Drop your resume here.
├── state/               ← Your persistent progress. Git-ignored by default.
│   ├── profile.md         Background, goals, constraints.
│   ├── resume-review.md   Honest critique of your resume.
│   ├── persona.md         The persona your resume implies + whether it's right.
│   ├── skills.md          Skill map with mastery tracking.
│   ├── progress-log.md    Dated log of every study session.
│   └── interview-log.md   Dated log of every mock interview.
├── prompts/             ← Optional prompts you can paste to trigger specific modes.
└── docs/                ← How it works, FAQ, troubleshooting.
```

The magic is that every file in `state/` is plain, human-readable markdown. You can read it, edit it, commit it to your own private fork, or wipe it and start fresh.

---

## The six phases

| Phase | What happens |
|---|---|
| 1. Kickoff | Short mentor interview about your background, goals, and constraints. |
| 2. Resume review | Honest written critique of what your resume says and where it's weak. |
| 3. Persona check | Is the persona your resume implies the right persona for **you**? |
| 4. Skill map | Every foundational, persona-specific, and resume-defensible skill you need. |
| 5. Study sessions | Ongoing, persistent deep work on one skill at a time. |
| 6. Mock interviews | Realistic, in-character interviews with an honest debrief. |

You can always jump back. Update your resume? Re-run Phase 2. Change target role? Re-run Phase 3.

---

## Works with

- **Claude Code** — the full experience. `cd` into the folder, run `claude`, you're in.
- **Cowork** — select this folder as your workspace and ask it to "start working through `CLAUDE.md`."
- **Any tool that reads markdown** — the state files are yours to inspect and edit by hand.

---

## Keeping your progress private

By default, `state/` is in `.gitignore` so your personal review, skill gaps, and mock interview transcripts never accidentally get pushed publicly. If you want to back them up, create your own **private** repo and point `state/` there, or just copy the folder to cloud storage.

Your resume file in `resume/` is also git-ignored by default.

---

## FAQ

**Is this actually free?** Yes. The repo is free. You need a Claude Code or Cowork subscription to run the AI side of it, but the framework itself costs nothing.

**Does it work for non-software roles?** Yes, if they are technical — hardware, EE, mech, bio, data, ML, devops, etc. For fully non-technical roles it will still run but the LeetCode and coding-interview parts won't apply.

**Can I use it with another AI?** The `CLAUDE.md` file is written for Claude, but the structure — prompts in `prompts/`, markdown state in `state/` — is portable. Adapt as needed.

**Will it be brutally honest with me?** Yes. That is the whole point. Kind, but honest. No flattery.

---

## Contributing / feedback

If you try this and it helps (or breaks), open an issue. Especially interested in:

- Personas the skill map doesn't handle well
- Prompts that produce noticeably better mock interviews
- Edge cases where the mentor goes off the rails

---

## License

MIT. Do whatever. If it helps you land a job, the best thank-you is a comment on the [SOWER video](https://www.youtube.com/@SowerVids) that brought you here.
