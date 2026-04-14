<div align="center">

# Master Your Resume

### Stop grinding LeetCode. Start mastering what's already on your resume.

An AI-powered interview mentor that lives in a folder on your computer.
Drop in your resume. Get honest feedback. Build real mastery. Land the job.

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Claude Code](https://img.shields.io/badge/Built%20for-Claude%20Code-blueviolet)](https://claude.com/claude-code)
[![YouTube](https://img.shields.io/badge/SOWER-YouTube-red?logo=youtube)](https://www.youtube.com/@SowerVids)

---

</div>

## The problem

Most people prepare for interviews backwards. They grind LeetCode for **300 hours** and spend almost no time mastering the skills they actually put on their resume. Then they walk in nervous — because deep down, they know they can't defend half of what they claimed.

**This repo flips that.**

> Your resume should tell one coherent story. Master every single skill on it at a mastery level. Then LeetCode is a 10-15 hour polish, not a 300-hour crutch.

Clone this repo, drop in your resume, open the folder in [Claude Code](https://claude.com/claude-code), and you get an honest mentor who remembers everything and picks up exactly where you left off — every single session.

No accounts. No subscriptions. No data leaving your machine.

---

## What it does

| | Phase | What happens |
|---|---|---|
| **1** | **Kickoff** | A short conversation about your background, goals, timeline, and target roles. |
| **2** | **Resume Review** | A brutally honest written critique — what's strong, what's weak, what to rewrite. |
| **3** | **Persona Check** | Is the story your resume tells actually the *right* story for you? |
| **4** | **Skill Map** | Every foundational, persona-specific, and resume-defensible skill you need — tracked. |
| **5** | **Study Sessions** | Deep, persistent work on one skill at a time. Socratic, not lecture-based. |
| **6** | **Mock Interviews** | Realistic, in-character interviews with a structured debrief and a real score. |

You move through these in order, but you can always jump back. Update your resume? Re-run Phase 2. Change target role? Re-run Phase 3. Everything adapts.

---

## Quick start

```bash
git clone https://github.com/SowerVids/master-your-resume.git
cd master-your-resume
```

Drop your resume into `resume/` — PDF, DOCX, Markdown, plain text, whatever you have.

Then start your mentor:

```bash
claude
```

Say **"let's get started"** and it takes it from there.

> First time using Claude Code? See the **[Getting Started guide](GETTING_STARTED.md)** for a slower walkthrough.

---

## How it works

Everything is plain markdown. Your progress, skill map, interview history — all stored in `state/` as human-readable files you own completely.

```
master-your-resume/
├── CLAUDE.md              # The mentor's brain (auto-loaded by Claude Code)
├── resume/                # Your resume goes here (git-ignored)
├── state/                 # Your progress, tracked across sessions (git-ignored)
│   ├── profile.md            Background, goals, constraints
│   ├── resume-review.md      Honest critique of your resume
│   ├── persona.md            The persona your resume implies
│   ├── skills.md             Skill map with mastery tracking
│   ├── progress-log.md       Dated log of every study session
│   └── interview-log.md      Dated log of every mock interview
├── prompts/               # Optional prompts for specific modes
└── docs/                  # How it works, FAQ, troubleshooting
```

Every time you open the folder and run `claude`, the mentor reads your state files and picks up exactly where you left off.

---

## What a session looks like

> *"I've got 45 minutes. Let's drill TCP today."*

> *"I'm nervous about system design. Give me a mock interview."*

> *"I just rewrote my experience section. Review it again."*

> *"Where am I at overall?"*

The mentor knows. It tracks your mastery on a four-level scale:

| Level | Meaning |
|---|---|
| `[ ]` Unassessed | Haven't tested this yet |
| `[~]` Learning | Can hold a basic conversation |
| `[+]` Proficient | Can answer most questions confidently |
| `[x]` Mastery | Can teach it, handle edge cases, debug live |

No one gets to declare mastery without proving it.

---

## Privacy

Your resume and all progress files are **git-ignored by default**. Nothing leaves your machine unless you choose to push it somewhere.

Want to back up your progress? Create a **private** repo or copy `state/` to cloud storage.

---

## Works with

- **[Claude Code](https://claude.com/claude-code)** — the full experience. `cd` into the folder, run `claude`, done.
- **Cowork** — select this folder as your workspace and say "let's get started."
- **Any markdown editor** — the state files are yours to read and edit by hand anytime.

---

## FAQ

<details>
<summary><strong>Is this actually free?</strong></summary>
<br>
The repo is free. You need a Claude Code or Cowork subscription to run the AI side, but the framework itself costs nothing.
</details>

<details>
<summary><strong>Does it work for non-software roles?</strong></summary>
<br>
Yes, if they're technical — hardware, EE, mech, bio, data, ML, devops, etc. For fully non-technical roles, it still works but the coding-interview parts won't apply.
</details>

<details>
<summary><strong>Will it be brutally honest with me?</strong></summary>
<br>
Yes. That is the entire point. Kind, but honest. No flattery. No participation trophies.
</details>

<details>
<summary><strong>Can I use it with another AI?</strong></summary>
<br>
The CLAUDE.md is written for Claude, but the structure — prompts, markdown state — is portable. Adapt as needed.
</details>

<details>
<summary><strong>I want to start over.</strong></summary>
<br>
Delete everything inside <code>state/</code> and start fresh. Your skill map, profile, and history will all reset.
</details>

---

## Contributing

If you try this and it helps (or breaks), [open an issue](https://github.com/SowerVids/master-your-resume/issues). Especially interested in:

- Personas the skill map doesn't handle well
- Prompts that produce better mock interviews
- Edge cases where the mentor goes off the rails

---

<div align="center">

**MIT License** — do whatever you want with it.

If it helps you land a job, the best thank-you is a comment on the [SOWER video](https://www.youtube.com/@SowerVids) that brought you here.

*A free companion to the [SOWER YouTube channel](https://www.youtube.com/@SowerVids).*

</div>
