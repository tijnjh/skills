---
name: split-commits
description: Look at the current uncommitted changes and propose splitting them into separate, focused commits, each with its own message and purpose, down to individual hunks within a file. A dry run that only proposes the list and then asks permission to commit and push. Use when the user asks to split, organise or group their changes into commits, or to commit their work in logical pieces.
---

# Split changes into commits

Propose how to split the current changes into focused commits. **Dry run:** don't stage, commit or push anything until the user explicitly gives permission.

## Steps

1. **Collect the full diff:** staged (`git diff --cached`), unstaged (`git diff`) and untracked files (`git ls-files --others --exclude-standard`). Note what is already staged, because the user may have staged it on purpose. If there are no changes, say so and stop.
2. **Understand each hunk.** Read enough of the surrounding code to know *why* each change was made, not just what it touches.
3. **Group by purpose, not by file.** Each commit does one thing: a feature, a fix, a refactor, a rename, formatting, dependency bumps, docs, tests for a specific change. Split a file across commits when its hunks serve different purposes. Keep tests with the change they test.
4. **Order the commits** so each one makes sense on its own and ideally builds: things that others depend on come first, such as refactors before the feature that uses them, or new helpers before their callers.
5. **Write messages in the repo's style** (check `git log --oneline -20` for conventional commits, casing and scope). Keep subjects short and imperative, and add a body only when the why isn't obvious.
6. **Don't force it.** If everything serves one purpose, propose a single commit and say why. If a hunk mixes purposes in a way that can't be split cleanly, say which commit it goes in.
7. **Flag problems** you notice instead of committing them silently: debug leftovers, secrets or `.env` files, unrelated stray files, generated files that shouldn't be committed.
8. **Present the list and ask for permission.**

## Output format

```
## Proposed commits (N), on branch <branch>

1. `feat(auth): add token refresh`
   - src/auth/refresh.ts (new)
   - src/auth/client.ts: hunk adding refreshToken() call (L40-58)
   Why separate: <one line>

2. `refactor: extract http retry helper`
   - ...

⚠️ Notes: <flagged files, things left out, anything odd, or "none">
```

End with one direct question, such as: **"Shall I make these N commits and push to `origin/<branch>`?"** Mention it if the branch is the default branch (`main`/`master`), and offer to create a branch first. Then stop and wait.

## After permission

Do only what was approved, which may be committing without pushing.

1. Save the full current state first so nothing can be lost: `git stash create` and note the hash, or write `git diff HEAD` to a temp patch.
2. Unstage everything (`git reset -q`), then build each commit in order by staging only its files and hunks. For partial files, write a patch with just those hunks and run `git apply --cached <patch>`. Don't use interactive `git add -p`. Commit with the proposed message.
3. After the last commit, check that the working tree matches the starting state: `git status` shows nothing left over except files deliberately excluded, and the code is identical.
4. Push only if permission covered it: `git push` (with `-u origin <branch>` if there's no upstream). Never force-push unless asked.
5. Report the commits made (`git log --oneline -N`) and the push result.
