---
name: outsource
description: Find hand-rolled abstractions and long or ugly implementations in a JS/TS project or diff, and propose replacing them with well-maintained npm packages (or built-in platform APIs) to cut lines of code. A dry run that only reports, with verified package stats and estimated lines saved. Use when the user asks to reduce LOC, slim down, outsource or deabstract code, find reinventions, or replace custom code with libraries.
---

# Outsource: replace hand-rolled code with packages

Find code that reinvents something a solid npm package (or the platform) already does, and propose swapping it in to reduce lines of code. **Dry run: report only.** Don't install packages, edit files or commit until the user approves.

## Scope

- If the user names files, a folder or "the whole project", use that.
- Otherwise use the current diff: uncommitted changes plus commits on this branch vs the default branch (`git diff $(git merge-base HEAD origin/HEAD)`). If that's empty, fall back to the whole project's source, skipping `node_modules`, build output, generated files and vendored code.

## Steps

1. **Learn the project.** Read `package.json`, detect the package manager from the lockfile, and note the runtime and targets (Node version, browser, edge, bundle-size sensitive?). List the dependencies already installed, which are the cheapest replacements.
2. **Hunt for candidates.** Look for code that is long, fiddly or ugly relative to what it does. Typical reinventions:
   - utilities: deep clone/merge/equal, debounce/throttle, groupBy, retry with backoff, memoize, sleep/timeout, unique IDs
   - dates and durations, formatting numbers/bytes/currency, slugify, pluralize, string casing
   - validation and parsing of input, env vars, query strings, URLs, CSV, YAML, semver
   - hand-written fetch wrappers, caching, rate limiting, concurrency pools, event emitters, queues
   - React/UI state machines, form handling, data fetching and caching
   - CLI arg parsing, logging, colours, glob/path handling, file walking
   - custom error-to-result plumbing, type guards, assert helpers
3. **Find a replacement for each candidate**, in this order of preference:
   1. a **built-in** platform API (for example `structuredClone`, `Object.groupBy`, `Intl.*`, `URL`/`URLSearchParams`, `AbortSignal.timeout`, `Array.prototype.toSorted`, `node:util parseArgs`) when the project's targets support it
   2. a package **already in the dependencies**
   3. a new, well-established package
4. **Verify every new package. Never suggest one you haven't checked.**
   - `npm view <pkg> name version license types dependencies time.modified`: it exists, the license is fine, and the dependency count is reasonable
   - `curl -s https://api.npmjs.org/downloads/point/last-week/<pkg>`: real adoption, which also rules out typosquats
   - its README or type definitions: the API you plan to use really exists and covers the behaviour the current code needs, including edge cases
   - skip it if it's unmaintained (no release in about 2 years with open bugs), huge for what it replaces, or a one-liner package (`is-odd`-style)
5. **Weigh it honestly.** Only propose a swap if it clearly cuts code or complexity. Drop candidates where the custom code is short and clear, has behaviour the package doesn't match, or where the dependency would cost more than it saves (bundle size, security surface, a heavy transitive tree).
6. **Report** in the format below, then stop and wait for approval.

## Output format

Sort by estimated lines saved, biggest first.

```
## Proposed replacements (est. total: −N LOC, +M deps)

### 1. <what it is>: path/to/file.ts:10-85 (76 LOC)
Current: <one line on what the code does and why it's heavy or ugly>
Replace with: `pkg-name` (new | already installed | built-in)
  v1.2.3 · MIT · 4.1M weekly downloads · last release 2026-09 · 0 deps · types included
After: ~6 LOC
```ts
<short sketch of the replacement call>
```
Caveats: <behaviour differences, migration notes, or "none">

## Considered and rejected
- path/to/file.ts:120: <what it is>. Kept because <reason>
```

## After approval

For each approved replacement only:
1. Install it with the project's package manager.
2. Replace the code, update callers, and delete the now-unused code, helpers and tests that only tested the removed code.
3. Run the typecheck, linter and tests, and fix anything that breaks.
4. Report the actual LOC change (`git diff --stat`).

Don't commit or push unless the user asks.
