# skills

agent skills for claude code, codex, cursor and all other agents that support the [agent skills](https://agentskills.io) format

## install

```sh
npx skills add tijnjh/skills                # pick from the list
npx skills add tijnjh/skills@mr-triage      # one skill
npx skills add tijnjh/skills -g             # global, for all projects
```

in claude code, install the skills as a plugin to get the `tijn:` namespace (for example `/tijn:mr-triage`):

```
/plugin marketplace add tijnjh/skills
/plugin install tijn@tijnjh
```

## skills

- **mr-triage**: sorts the unresolved threads of a gitlab MR into ⁉️ invalid, ✨ trivial and 🤮 regurgitate. proposes one commit for each trivial fix. changes nothing
- **tidy-changes**: makes the unstaged changes easier to read. adds blank lines between blocks and removes comments that only repeat the code. uses stylize-prose for the comments that stay
- **outsource**: finds custom or long code and proposes npm packages or built-in APIs to replace it, to decrease the LOC. changes nothing
- **split-commits**: proposes how to split the current changes into focused commits, down to single hunks. then asks for permission to commit and push
- **verify-changes**: runs each substantial change to prove that it works, with temporary tests, playwright or a browser, API requests and scripts. reports all changes that it cannot verify
- **deabstract**: removes code to make the full project simpler: unused code, pass-through wrappers, premature abstractions and too much edge-case handling
- **stylize-prose**: rewrites prose to be concise, in ASD-STE100 simplified technical english, all lowercase except abbreviations, with no periods at the end and no apostrophes
