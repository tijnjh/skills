---
name: tidy-changes
description: Tidy the current unstaged git changes for readability. Adds breathing room (blank lines between logical blocks) and strips comments that only restate the code, keeping the few that explain something the code can't, rewritten lowercase, short and without a trailing period. Use when the user asks to tidy, clean up, declutter or make the current changes more readable, or to remove unneeded comments.
---

# Tidy unstaged changes

Make the current unstaged changes easier to read and grok. Only change formatting and comments. The code's behaviour must stay exactly the same.

## Scope

- Work **only** on unstaged changes: the lines added or modified in `git diff` (working tree vs index), plus new untracked files (`git ls-files --others --exclude-standard`).
- Don't touch staged changes, or code outside the changed lines, even in the same file.
- Don't stage, commit or push anything.

## Steps

1. Run `git diff -U0` and list the untracked files to find exactly which lines are in scope. If nothing is unstaged, say so and stop.
2. For each changed file, read the surrounding code so the edits fit the file's existing style.
3. Apply the two passes below to the in-scope lines only.
4. Check the result with `git diff`. It should contain only blank-line and comment changes on top of the original changes. Run the project's formatter or linter on the touched files if it has a quick one, and make sure it doesn't undo the blank lines.
5. Report briefly: the files touched, how many comments were removed, and any you kept or rewrote.

## Pass 1: breathing room

Add blank lines to separate logical steps, so each block reads as one idea:

- between groups of related statements (setup → work → result)
- before and after multi-line blocks such as `if`, loops, `try`, and nested functions
- before a `return` that follows other statements
- between declarations of functions, methods, classes and types

Don't:
- put a blank line between every line. Lines that belong together stay together
- add blank lines right after an opening brace or right before a closing one
- use more than one blank line in a row, or go against the language's formatter conventions

## Pass 2: comments

Remove every comment that only says what the code already shows: comments that narrate (`// loop over users`), restate a name (`// get the config`), or label a section of obvious code, plus commented-out code and leftover debug notes.

**Keep** a comment only if a reader couldn't work it out from the code alone, such as:
- *why* something is done a non-obvious way: a workaround, a bug in a dependency, a performance reason
- a hidden constraint, invariant or ordering requirement
- a reference you can't infer, like a ticket, spec or link
- a `TODO` or `FIXME` that is still relevant

That should be a small minority.

Rewrite every comment you keep with the **`stylize-prose`** skill. Load it and apply all three of its passes (concise, ASD-STE100, mechanical style) to the comment text only. Keep each comment as short as possible, a few words if you can. Identifiers and code inside a comment keep their exact spelling.

If `stylize-prose` isn't installed, apply these rules yourself:
- all lowercase, except abbreviations and identifiers
- minimal and concise, in simple active sentences
- no trailing period and no apostrophes (dont, cant)

```ts
// Before
// Retry the request because the API sometimes returns 502 on the first call after a cold start.

// After
// api returns 502 on first call after cold start
```

**Never touch** comments that do something: shebangs, license headers, linter and compiler directives (`eslint-disable`, `@ts-expect-error`, `# noqa`, `# type: ignore`, `//go:build`, `#pragma`), and docstrings or JSDoc that make up a public API's documentation, unless they are empty or only repeat the signature.
