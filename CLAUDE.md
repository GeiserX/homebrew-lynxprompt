# CLAUDE.md

This repo is the public Homebrew tap for the LynxPrompt CLI (npm package `lynxprompt`). The code of the CLI is in [GeiserX/LynxPrompt](https://github.com/GeiserX/LynxPrompt), under `cli/`.

## The formula is generated

Do not edit `Formula/lynxprompt.rb` here. For every stable release, the job `update-homebrew` in LynxPrompt's [`publish-cli.yml`](https://github.com/GeiserX/LynxPrompt/blob/main/.github/workflows/publish-cli.yml) writes the whole file again and pushes it to `main` as `Update lynxprompt to X.Y.Z`. An edit made here is lost the next time it runs. To change the description, the dependencies or the test, change the template in that job. The change reaches the tap with the next stable release. A prerelease, or a run for npm only, does not touch the formula.

## Files

- `Formula/lynxprompt.rb`: the formula. It installs the npm tarball with Homebrew's `node@22`.
- `.github/workflows/formula.yml`: runs when the formula or the workflow changes. It checks the install routes in the README: Homebrew refuses the bare name, the full name installs, and the upgrade by short name works. Then it runs `brew test` and `brew audit`.
- `.github/workflows/stale.yml`: closes inactive issues.
- `docs/images/`: the banner of the README, and the social preview, which is uploaded by hand in the repo settings. Both show the install command, so change them together with the README. Their text is drawn as outlines, so a text search does not find it.

## Checks

```bash
brew style Formula/lynxprompt.rb
actionlint
```

The install itself is tested in CI.

## Conventions

- Always write the install command with the full name: `brew install GeiserX/lynxprompt/lynxprompt`.
- Pin every GitHub Action to a commit. Dependabot updates the pins.
- The tap is GPL-3.0-or-later (`LICENSE`). The `license` line in the formula is the license of the CLI, AGPL-3.0-or-later.

<!-- BEGIN BEADS INTEGRATION v:1 profile:minimal hash:6cd5cc61 -->
## Beads Issue Tracker

This project uses **bd (beads)** for issue tracking. Run `bd prime` to see full workflow context and commands.

### Quick Reference

```bash
bd ready              # Find available work
bd show <id>          # View issue details
bd update <id> --claim  # Claim work
bd close <id>         # Complete work
```

### Rules

- Use `bd` for ALL task tracking — do NOT use TodoWrite, TaskCreate, or markdown TODO lists
- Run `bd prime` for detailed command reference and session close protocol
- Use `bd remember` for persistent knowledge — do NOT use MEMORY.md files

**Architecture in one line:** issues live in a local Dolt DB; sync uses `refs/dolt/data` on your git remote; `.beads/issues.jsonl` is a passive export. See https://github.com/gastownhall/beads/blob/main/docs/SYNC_CONCEPTS.md for details and anti-patterns.

## Agent Context Profiles

The managed Beads block is task-tracking guidance, not permission to override repository, user, or orchestrator instructions.

- **Conservative (default)**: Use `bd` for task tracking. Do not run git commits, git pushes, or Dolt remote sync unless explicitly asked. At handoff, report changed files, validation, and suggested next commands.
- **Minimal**: Keep tool instruction files as pointers to `bd prime`; use the same conservative git policy unless active instructions say otherwise.
- **Team-maintainer**: Only when the repository explicitly opts in, agents may close beads, run quality gates, commit, and push as part of session close. A current "do not commit" or "do not push" instruction still wins.

## Session Completion

This protocol applies when ending a Beads implementation workflow. It is subordinate to explicit user, repository, and orchestrator instructions.

1. **File issues for remaining work** - Create beads for anything that needs follow-up
2. **Run quality gates** (if code changed) - Tests, linters, builds
3. **Update issue status** - Close finished work, update in-progress items
4. **Handle git/sync by active profile**:
   ```bash
   # Conservative/minimal/default: report status and proposed commands; wait for approval.
   git status

   # Team-maintainer opt-in only, unless current instructions forbid it:
   git pull --rebase
   git push
   git status
   ```
5. **Hand off** - Summarize changes, validation, issue status, and any blocked sync/commit/push step

**Critical rules:**
- Explicit user or orchestrator instructions override this Beads block.
- Do not commit or push without clear authority from the active profile or the current user request.
- If a required sync or push is blocked, stop and report the exact command and error.
<!-- END BEADS INTEGRATION -->

## Where the tracker syncs

This repo is public, so its tracker syncs only to the private remote named by `sync.remote` in `.beads/config.yaml`. The block above says sync uses "your git remote". Here that never means this GitHub repo. Don't add it as a Dolt remote and don't push `refs/dolt/*` to it.
