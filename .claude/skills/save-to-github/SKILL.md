---
name: save-to-github
description: Offer to commit and push finished work to GitHub (inbalkahan1/egg-tracker). Use right after finishing a major feature or fix in this project, and whenever the user asks to save, commit, push, back up or update GitHub. The user is not a git expert, so explain in plain words.
---

# Save work to GitHub

The user is not a git expert. Do the git work for them and explain it in plain language. Avoid jargon; if a git term is unavoidable, say what it means in a few words.

## When to offer

After you finish a major feature or a meaningful fix, and it has been run or checked, ask the user (with AskUserQuestion) whether to save it to GitHub. Don't ask after tiny edits, half-finished work, or while the code is broken. Once per feature is enough; if they say no, don't ask again for the same changes.

In the question, say in one or two sentences what would be saved (which files, what changed), e.g.:
"The display sliders are done. Save them to GitHub? (changes egg_oil_detector.py)"

Options: "Yes, save and push" / "Not now".

## Steps when the user says yes

1. `git status --short` and `git diff --stat`. If git fails with "Input/output error", the external SSD has disconnected: tell the user to reconnect it / reopen the folder, and stop.
2. Pick the files that belong to the feature. Never add data or outputs (videos, results/, projects/, validation/, angle_collection/, .xlsx, .png, .pdf, logs) even if .gitignore misses them, and never add secrets. If there are other unrelated changed files, ask whether to include them.
3. Add the files by name (`git add <files>`, not `git add -A`).
4. Commit with a short, clear message describing the feature in plain words, ending with the attribution line required by the session.
5. `git push origin main`.
   - If the push is rejected because GitHub has newer commits, run `git pull --rebase origin main` and push again. If that hits a conflict, stop and explain the situation simply — never use `--force`.
   - If it fails for authentication/network reasons, explain and stop.
6. Tell the user in one or two sentences what was saved, and give the link https://github.com/inbalkahan1/egg-tracker/commits/main.
