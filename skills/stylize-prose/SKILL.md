---
name: stylize-prose
description: Rewrite prose in the user's house style. Makes it concise by cutting the obvious, converts it to ASD-STE100 Simplified Technical English, then applies the mechanical rules — all lowercase except abbreviations, no trailing periods, and no apostrophes (dont, cant). Use when the user asks to stylize, stylise, restyle or rewrite text, docs, READMEs, comments, commit messages or UI copy in their style, or mentions STE or simplified technical english.
---

# Stylize prose

Rewrite text in three passes, in this order. Each pass works on the output of the one before.

## Scope

- Use the text the user pastes, or the files they name, such as Markdown, docs, UI copy or comments. Edit files in place. Return pasted text as the result.
- **Never change:** code blocks, inline code, identifiers, file paths, URLs, commands, version numbers, frontmatter keys, or direct quotes from other people.

## Pass 1: concise

- Cut what is obvious anyway: filler, throat-clearing ("in order to", "it is worth noting that", "basically"), restating the heading, and explaining what the reader clearly already knows.
- Cut hedges and empty intensifiers ("very", "really", "just", "simply", "quite").
- Merge or drop sentences that repeat each other.
- Keep every fact, instruction, warning and number. Shorter must not mean less information.

## Pass 2: ASD-STE100 (Simplified Technical English)

- **Words:** use simple, common words, and only one meaning for each word ("use", not "utilise"; "start", not "initiate"; "make sure", not "ensure"). Use the same term for the same thing every time. Technical names are allowed.
- **Sentence length:** at most 20 words for instructions, and at most 25 for descriptions.
- **Instructions:** write them in the imperative, with one instruction per sentence, unless two actions happen at the same time.
- **Voice:** use the active voice. Say who or what does the action.
- **Verbs:** use simple tenses: present, past and future. Don't use "-ing" verb forms ("when installing" → "when you install"). Don't use phrasal verbs ("set up" → "configure", "find out" → "find").
- **Clarity:** don't leave out words that make the meaning clear, such as "the", "a" or "that", just to make the text shorter.
- **Warnings:** put the condition or warning before the instruction it applies to.
- **Paragraphs:** at most 6 sentences, and one topic per paragraph.
- **Lists:** use a vertical list for sequential steps.

## Pass 3: mechanical style

1. **Lowercase everything**, including the start of a sentence, headings, list items, proper nouns and "i". The only exception is **abbreviations and acronyms**, which keep their capitals (API, URL, EU, CLI, PR, JSON, ASD-STE100). Text that Scope says to leave unchanged keeps its case.
2. **Periods:** remove the period at the end of a sentence when nothing follows it on that line, in that list item or in that paragraph. Keep a period only where it **separates** two sentences on the same line. Question marks, exclamation marks and colons stay.
3. **No apostrophes:**
   - Contractions lose the apostrophe: don't → dont, can't → cant, isn't → isnt, you're → youre, it's → its.
   - If dropping the apostrophe makes a different real word, write the full form instead: we're → we are (not "were"), we'll → we will, i'll → i will, he'll → he will, she'll → she will, we'd → we would.
   - For possessives, drop the apostrophe ("the user's config" → "the users config"). If that makes the meaning unclear, rephrase instead ("the config of the user").

## Example

Before:
> In order to get started, you'll want to make sure that you've installed the CLI. It's really important that you don't skip this step, because the setup won't work otherwise.

After:
> install the CLI before you start. if you dont install it, the configuration will fail

## Output

For pasted text, return only the rewritten text, unless the user asks for an explanation. For files, edit them and list the files you changed in one line.
