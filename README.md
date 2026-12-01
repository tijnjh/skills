# skills

Agent skills for Claude Code, Codex, Cursor and any agent that supports the [Agent Skills](https://agentskills.io) format.

## Install

```sh
npx skills add tijnjh/skills                # pick from the list
npx skills add tijnjh/skills@mr-triage      # one skill
npx skills add tijnjh/skills -g             # global, for all projects
```

## Skills

- **mr-triage**: dry-run triage of unresolved GitLab MR threads into ⁉️ INVALID / ✨ TRIVIAL / 🤮 REGURGITATE, proposing one commit per trivial fix.
- **tidy-changes**: tidies the current unstaged changes: adds breathing room between blocks and strips comments that only restate the code (kept ones become lowercase, short, no period).
- **outsource**: finds hand-rolled or bloated code and proposes replacing it with vetted npm packages or built-in APIs to cut LOC (dry run).
- **split-commits**: proposes splitting the current changes into focused commits (down to hunks), then asks permission to commit and push.
- **verify-changes**: proves each substantial change works by running it (temp tests, Playwright/browser, API requests, scripts) and reports anything it could not verify.
- **deabstract**: simplifies the whole project by removing code: unused code, pass-through wrappers, premature abstractions and over-defensive edge-case handling.
- **stylize-prose**: rewrites prose to be concise, in ASD-STE100 simplified technical english, all lowercase except abbreviations, no trailing periods, no apostrophes.
