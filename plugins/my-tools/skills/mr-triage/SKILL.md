---
name: mr-triage
description: Dry-run triage of all unresolved review threads on the GitLab merge request for the current branch. Sorts each thread into INVALID, TRIVIAL or REGURGITATE and proposes one commit per trivial fix, without changing anything. Use when the user asks to go through, triage, handle or review the MR comments, review threads or feedback on their branch.
---

# MR thread triage (dry run)

Go through every unresolved thread on the merge request for the current branch, decide what to do with each one, and report back. **This is a dry run.**

## Hard rules (until the user approves)

Do NOT:
- edit, create or delete files in the working tree
- commit, amend, stash, rebase or push
- resolve, close, reply to, react to or otherwise modify any thread or the MR

Only read: `git`, the repo's files, and GET requests through `glab`.

## Steps

1. **Fetch the threads.** Run `bash <this skill's dir>/scripts/fetch-threads.sh` (pass an MR number as the first argument if the user named one). It prints the MR info and every unresolved thread with its file, line and notes. If `glab` isn't logged in or no MR exists for the branch, stop and say so.
2. **Read the context for each thread.** Open the file around the commented line in the current working tree, and read the whole conversation (later notes can change the request). If `commented_on_sha` differs from the MR's `diff_refs.head_sha`, check whether the code has already changed since the comment was written.
3. **Classify each thread** into exactly one category:

   - ⁉️ **INVALID**: not worth implementing, already addressed, or simply wrong. Give a one-line reason. (After approval it gets closed without a comment.)
   - ✨ **TRIVIAL**: a clear, small, local fix with one obvious correct answer: a typo, rename, missing null check, simple refactor the reviewer spelled out, a GitLab suggestion block. No design decisions, no behaviour changes someone might disagree with, no changes spanning many files.
   - 🤮 **REGURGITATE**: anything else that is valid: it needs more work, a design decision, product input, an answer to a question, or you're not sure. **When in doubt, pick this one.** It is better to escalate than to guess.

4. **Report** in the format below and stop. Wait for approval.

## Output format

Sort by category in this order, and give every thread its link: `<MR web_url>#note_<first note id>`.

```
## ⁉️ INVALID (n)
- **path/to/file.ts:42** by @author: <link>
  > <short quote of the comment>
  Why invalid: <one line>

## ✨ TRIVIAL (n)
- **path/to/file.ts:42** by @author: <link>
  > <short quote of the comment>
  Fix: <what you will change>

### Commits I'll make after approval (one per fix)
1. `fix(scope): <message>`: path/to/file.ts (thread link)
2. ...

## 🤮 REGURGITATE (n)
### path/to/file.ts:42 by @author: <link>
<the full thread, verbatim: every note, with its author, as a quote>

**Why this isn't trivial/invalid:** <explanation: what decision or work is needed, the options you see, and your recommendation if you have one>
```

Quote REGURGITATE threads **verbatim**, never as a summary. Write commit messages in the repo's own style (check `git log --oneline -20`).

## After approval

Do only what the user approves. If they approve all of it:
- For each TRIVIAL fix: make the change, run the relevant checks or tests if they're quick, and make **one commit per fix** with the message you proposed.
- Resolve the approved INVALID threads **without a comment**:
  `glab api -X PUT "projects/<project_id>/merge_requests/<iid>/discussions/<discussion_id>?resolved=true"`
- Don't push and don't resolve the TRIVIAL threads unless the user asks. Afterwards, tell them which commits you made.
