---
name: deabstract
description: Make the whole project's code cleaner, more straightforward and readable by removing code. Deletes premature abstractions, pass-through wrappers, unused code and over-engineered edge-case handling that isn't worth it, letting errors bubble up instead. Use when the user asks to simplify, clean up, deabstract, declutter or reduce the code across the project, or to get rid of over-engineering.
---

# Deabstract

Make the code across the project cleaner and more straightforward, mainly by **deleting code**. Success means the net line count goes down while the code gets easier to follow. Adding code is rarely the answer.

## Scope

The entire project's source, unless the user narrows it. Skip `node_modules`, vendored code, build output, generated files and lockfiles.

## What to remove

1. **Unused code:** unused exports, functions, components, variables, parameters, types, props, config options, feature flags that are always on or off, dead branches, and commented-out code. Prefer the project's own tooling to find them, such as `knip`, `ts-prune`, `vulture`, `deadcode` or compiler warnings, then confirm with a search. Watch out for dynamic use: string-based imports, reflection, routes, DI, public package exports.
2. **Pointless abstractions:**
   - wrappers that only pass through to another function or library
   - one-implementation interfaces, base classes and factories
   - "manager", "service", "helper" or "util" layers with a single caller
   - indirection through config or registries for something used in one place
   - generic types or parameters that only ever have one value
   - hooks or components that just rename another one

   Inline them into the callers.
3. **Edge-case handling that isn't worth it:** defensive checks for states that can't happen, try/catch blocks that only log and rethrow (or swallow errors), fallbacks and retries nobody needs, null checks on values that are never null, and validation repeated in several layers. Remove it and let errors **bubble up** to one place that actually handles them.
4. **Verbose code:** long-winded loops, flags and temporary variables that a direct expression or built-in says more clearly, plus duplicated logic that can collapse into one obvious version.

## What to keep

- Validation and error handling at **trust boundaries:** user input, external APIs, auth, file and network I/O whose failure users actually hit.
- Anything protecting against data loss, security issues or money mistakes.
- Abstractions that earn their keep: several real implementations, a real seam for tests, or hiding genuinely complex logic.
- The **public API** of a library or package. Flag removals there instead of doing them.

When unsure, keep the code and mention it in the report.

## Steps

1. Learn the project: its layout, how to typecheck, lint and test it, and its conventions. Record `git status` so your changes stay separate from the user's.
2. Survey the codebase and list the candidates, starting with the biggest wins.
3. Work in small batches, one theme or area at a time. After each batch run the typecheck, linter and tests, and fix or revert anything that breaks.
4. When code is removed, also delete what only existed for it: its tests, types, mocks, fixtures, imports and dependencies (remove packages that are no longer used from `package.json` or the equivalent).
5. Don't commit or push. Leave the changes for the user to review.

## Report

```
## Deabstract: −N LOC net (+a / −b), checks: <typecheck/lint/tests status>

### Removed
- **Unused:** <items, with files>
- **Inlined abstractions:** <wrapper/class/hook → where it was inlined>
- **Edge-case handling dropped:** <what, and where errors now bubble to>
- **Simplified:** <items>

### Behaviour changes to be aware of
- <e.g. invalid X now throws instead of silently defaulting to Y>

### Left alone on purpose
- <item>: <why: trust boundary, public API, unsure about dynamic use…>
```

The "behaviour changes" section is required whenever edge-case handling was removed. If it's empty, say so.
