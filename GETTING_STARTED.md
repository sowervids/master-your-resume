# Getting Started

A slower walkthrough for people who haven't used Claude Code or Cowork before.

---

## Step 1 — Install Claude Code (or use Cowork)

**Claude Code** (recommended for this repo, because it auto-loads `CLAUDE.md`):

```bash
# macOS / Linux
curl -fsSL https://claude.com/install.sh | bash
```

Full install docs: https://docs.claude.com/en/docs/claude-code/quickstart

**Cowork** works too. Open the Claude desktop app, switch to Cowork mode, and select this folder when prompted.

---

## Step 2 — Clone the repo

```bash
git clone https://github.com/SowerVids/master-your-resume.git
cd master-your-resume
```

---

## Step 3 — Add your resume

Drop your resume into the `resume/` folder. Any of these work:

- `resume.pdf`
- `resume.docx`
- `resume.md`
- `resume.txt`

Name it whatever you want. The mentor will find it.

> Your resume is git-ignored by default, so it stays on your machine.

---

## Step 4 — Start the mentor

In Claude Code:

```bash
claude
```

Then say:

> Let's get started.

That's it. The mentor will:
1. Notice you're brand new (nothing in `state/` yet)
2. Run a short kickoff interview to learn about you
3. Read your resume
4. Give you an honest review
5. Talk through whether the persona fits
6. Build your skill map
7. Start working on skills with you

Each future time you open the folder and run `claude`, it picks up exactly where you left off.

---

## Step 5 — Daily use

Typical sessions look like:

> "I've got 45 minutes. Let's drill TCP today."

> "I'm nervous about system design. Give me a mock interview."

> "Update my resume review — I just rewrote the experience section."

> "Where am I at overall?"

The mentor knows. It reads your state files before every response.

---

## Troubleshooting

**The mentor doesn't remember our last session.**
Check that your `state/` folder has files in it. If it was wiped, that's the issue. Also make sure you opened the same folder you worked in last time.

**I want to start over.**
Delete everything inside `state/` and start again. Your skill map, profile, and history will all reset.

**I want to track progress in git.**
Remove `state/` from `.gitignore` and commit. Best practice: use a **private** fork for this, not the public one.

**It's being too nice / too harsh.**
Tell it. "Be more direct" or "Ease up, I just want to learn" both work. Or edit the "Tone" section of `CLAUDE.md` to match your preference.

---

## What to do after you land the job

1. Update your resume in `resume/` with the new role.
2. Re-run Phase 2 (resume review) and Phase 3 (persona check) for your next move.
3. Share the repo with someone else who needs it.
4. Drop a comment on the [SOWER](https://www.youtube.com/@SowerVids) video.
