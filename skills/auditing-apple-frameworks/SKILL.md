---
name: auditing-apple-frameworks
description: Use when asked whether a Swift or Apple-platform project (iOS, iPadOS, macOS, tvOS, watchOS, visionOS) reinvents something Apple already provides, such as hand-built tooltips instead of TipKit, "could we have used an Apple framework or API for this", needless custom views, helpers, scripts or test utilities, or when a new Xcode or OS SDK may have made custom code unnecessary.
---

# Auditing for Apple frameworks

Judge **jobs, not names**. For each custom piece ask: what job does this do, which Apple API does that job on this project's minimum OS, and what exactly would be lost? The result is a report with evidence. Project code stays as it is.

## Steps

1. **Scope.** Note the minimum OS, the SDK version, the imports, third-party packages, and files and lines per feature area. Read where the project records its reasons: CLAUDE.md, README, journal, design documents, code comments, and the git history of the custom files.
2. **Read** every source file, with test helpers, fixtures, UI tests and developer scripts, and also Info.plist, the build settings and script phases in the project file, and what is in the asset catalogs: hand-kept entries hide there. A third-party package whose job Apple now does is a finding too. Above about 15,000 lines, give each feature area to its own parallel agent, with tests as an area of their own; hand each one the sections "Verdicts", "Evidence" and the finding form below.
3. **Look up** each job in [references/jobs.md](references/jobs.md), then in the SDK, and in Apple's documentation (`DocumentationSearch` of Xcode's MCP server, if there, with its `frameworks` filter and one precise question, as answers are long) for what the declaration leaves open. The map only gives starting points; newer APIs are found in the SDK:
   `bash <this skill's folder>/scripts/find-api.sh scrollPosition iphonesimulator` shows where a symbol is declared and since which OS version.
4. **Check** every Replace yourself at the source and in the SDK, settle findings on which two agents disagree, and count lines and uses again before writing a number down.
5. **Write** the report to `docs/audits/YYYY-MM-DD-apple-frameworks.md`, or where the user asks, following the project's rules for branches. In the reply give the counts, the best few and the path.

## Verdicts

| Verdict | When |
|---|---|
| **Replace** | Apple's API does the whole job on the minimum OS, and nothing is lost. A change that only improves things is still a Replace; name it. In a library, public API that others may call counts as lost |
| **Consider** | It does part of the job, takes something away or changes what people are used to, or breaks a rule the project wrote down. Name the trade-off and recommend one way |
| **Keep** | It doesn't do the job. Name the API that was looked at and the one thing it lacks |

The minimum OS is the one the project states, also where Xcode no longer accepts it; say so then. An API that is newer is a Consider, with the version that would unlock it. For tests, scripts and Mac tools the installed Xcode and simulators count, not the app's minimum OS.

## Evidence

- Mark each claim **Tried** (it ran), **SDK** (declared there, this use not run), **Documented** (the project or Apple says so) or **Read** (follows from the code, not run).
- Try it when a verdict depends on behavior; this changes more verdicts than anything else. [references/trying-it-out.md](references/trying-it-out.md) has the quickest ways. For logic a Mac program will do: `swiftc -O x.swift -o x && ./x` (`swift x.swift` can't link most frameworks).
- Zero hits count only after the same search has found something you know is there. Unquoted `--include=*.swift` in zsh, and `\b` in `git grep` or `awk`, silently find nothing.
- When a framework seems to lack something, read its whole interface for a modifier, option or style before writing Keep. That missing piece is often one page further on.
- A recorded reason was true for the OS of its day. Name the reasons worth trying again with the next OS.

## Finding form

Every Replace and Consider fills all of these; a Keep fills the columns of its table below:

`job` · `file:line` and lines of custom code · Apple symbol and **since which OS** · what changes or is lost · evidence · effort (S: a few lines, M: several files with tests, L: a change of design) and risk

## Report

1. **The answer**: how many of each verdict, with Consider split into "recommended" and "little to gain"; the size of the biggest one, and which few to do first
2. **Replace**, a table, best first
3. **Consider**, a table, best first, with one line of recommendation each; the ones with little to gain in one list
4. **Keep**, a table: ours · Apple symbol looked at, since which OS · what is missing · documented or found now · try again with the next OS?
5. **Already right**, one line
6. **Noticed on the way**: outdated Apple APIs, custom code that nothing uses, bugs seen; a line each, as they are not findings
7. **Coverage**: read in full, only searched, not covered, not tried
