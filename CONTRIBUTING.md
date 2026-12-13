# Contributing

- [Contributing](#contributing)
  - [Reporting Bugs](#reporting-bugs)
    - [How to Submit a Bug Report](#how-to-submit-a-bug-report)
  - [Suggesting Enhancements](#suggesting-enhancements)
    - [How to Submit an Enhancement](#how-to-submit-an-enhancement)
  - [Code Contributions](#code-contributions)
    - [Local Development](#local-development)
    - [Branches](#branches)
    - [Commits](#commits)
    - [Pull Requests](#pull-requests)

Thank you for taking the time to contribute.

These guidelines are intended to make contributions consistent and easy to review across repositories. They are guidance, not hard instructions, and maintainers may adapt them when needed.

## Reporting Bugs

Before creating a bug report, search existing issues to avoid duplicates.

When opening a bug report, include enough context for someone else to reproduce the issue and understand the impact.

> [!NOTE]
> If you find a closed issue that looks similar, open a new issue and link the previous one.

### How to Submit a Bug Report

Open a bug report and provide the following:

- A clear, descriptive title
- Reproduction steps (minimal and reliable if possible)
- Current behavior and expected behavior
- Relevant environment details (for example OS, runtime, browser, framework versions)
- Logs, stack traces, screenshots, or recordings when useful

If the issue is intermittent, describe how often it happens and known triggers. If the issue appeared after a change, mention the last known working version or commit if available.

## Suggesting Enhancements

Before submitting an enhancement, check whether a similar request already exists.

Enhancement requests can include new features, changes to existing behavior, usability improvements, or performance improvements.

### How to Submit an Enhancement

Open a feature request and provide the following:

- A clear problem statement
- The proposed solution
- Alternatives considered or current workarounds
- Expected impact (who benefits and how)

Concrete examples, API sketches, UI mockups, or references are helpful when relevant.

## Code Contributions

### Local Development

This project needs a macOS machine with [Homebrew](https://brew.sh), [dotdrop](https://github.com/deadc0de6/dotdrop), [fish](https://fishshell.com), [uv](https://docs.astral.sh/uv) (for the Python linting and tests) and [betterleaks](https://github.com/betterleaks/betterleaks) (for the secret scan).

This project uses [`just`](https://github.com/casey/just) as its task runner. Run `just --list` for the full set; these are the ones you need day to day:

| Command                       | What it does                                                                                                                |
| ----------------------------- | --------------------------------------------------------------------------------------------------------------------------- |
| `just install`                | Runs the full bootstrap, the six recipes below                                                                              |
| `just install-brew-packages`  | Syncs the `Brewfile`, removing anything unlisted                                                                            |
| `just install-dotfiles`       | Deploys both dotdrop profiles, overwriting existing files                                                                   |
| `just install-fish-plugins`   | Installs [Fisher](https://github.com/jorgebucaran/fisher) if missing, then syncs the plugins                                |
| `just install-macos-defaults` | Writes the [f.lux](https://justgetflux.com), [Tailscale](https://tailscale.com) and Rex preferences; restart each app after |
| `just build-bat-cache`        | Rebuilds the [`bat`](https://github.com/sharkdp/bat) theme cache                                                            |
| `just link-vault`             | Symlinks the iCloud [Obsidian](https://obsidian.md) vault to `~/Vault`                                                      |
| `just format`                 | Fixes and formats the Python and fish files                                                                                 |
| `just lint`                   | Checks the Python and fish files without changing them                                                                      |
| `just audit`                  | Audits the uv dependencies and scans the git history for secrets                                                            |
| `just test`                   | Runs the [pytest](https://github.com/pytest-dev/pytest) suite                                                               |
| `just check`                  | Runs `lint`, `audit`, then `test`                                                                                           |
| `just update`                 | Upgrades `uv.lock` and realigns `pyproject.toml` to it                                                                      |
| `just refresh`                | Runs `install`, `update`, `format`, then `check`                                                                            |

This repository is a read-only mirror of the maintainer's private monorepository, where every change lands before it syncs here. CI runs there, and lints and tests this repository on every change.

1. Fork the repository and clone your fork locally
2. Create a branch using the naming pattern described below
3. Make your changes, run `just install-dotfiles` to confirm the dotdrop templates still render and deploy cleanly, then run `just check` before opening a pull request

> [!IMPORTANT]
> Behavioral code changes should include or update tests.

There are no GitHub Actions workflows, so `just check` locally is the whole gate.

### Branches

Branch names follow the pattern `<type>/<short-description>` using the same type prefixes as commits. The description should be lowercase kebab-case, brief, and specific enough to identify the change at a glance.

Examples:

```
feat/herdr-theme-block
fix/fish-path-order
docs/untracked-local-files
refactor/brewfile-groups
```

A branch covering multiple unrelated changes should be split. One concern per branch makes review and bisect much easier.

### Commits

Use clear, focused commits with descriptive messages.

This project follows [Conventional Commits](https://www.conventionalcommits.org/en/v1.0.0/).

**Format**

```
<type>(<scope>): <subject>

[optional body]
```

- **type** - one of the prefixes from the table below
- **scope** - the module, command, or area being changed (e.g. `claude`, `brew`, `fish`, `herdr`, `zed`); omit when the change is truly cross-cutting
- **subject** - imperative mood, lowercase, no trailing period, 72 characters or fewer
- **body** - optional; use it to explain _why_, not _what_; wrap at 72 characters

**Type prefixes**

| Prefix     | When to use                                                                                             |
| ---------- | ------------------------------------------------------------------------------------------------------- |
| `feat`     | A new feature or user-facing capability                                                                 |
| `fix`      | A bug fix that corrects incorrect behavior                                                              |
| `docs`     | Changes to documentation only (README, comments, guides)                                                |
| `refactor` | Code restructuring that does not change external behavior (renaming, extracting functions, simplifying) |
| `test`     | Adding, updating, or fixing tests without changing production code                                      |
| `chore`    | Maintenance tasks that don't affect source code or tests (dependency bumps, config tweaks, .gitignore)  |
| `ci`       | Changes to CI/CD configuration and scripts (GitHub Actions, workflows, pipelines)                       |
| `build`    | Changes to the build system or external dependencies (manifests, build scripts, justfile)               |
| `perf`     | A code change that improves performance without altering functionality                                  |
| `style`    | Formatting-only changes (whitespace, semicolons, linting) with no logic changes                         |
| `design`   | Changes to visual or UI design assets and layout                                                        |
| `revert`   | Reverts a previous commit (reference the reverted commit hash in the body)                              |

**Examples**

```
feat(fish): add the cargo bin directory to PATH
fix(herdr): load the morok theme block
feat(brew): add betterleaks
feat(claude): add the statusline git branch segment
```

### Pull Requests

- Fill out the pull request template completely
- Keep the pull request focused and scoped to one change set
- Ensure tests and checks pass before requesting review
- Update documentation when behavior or interfaces change
- Respond to review feedback and keep the branch up to date with the target branch

Maintainers may ask for changes, additional tests, or scope adjustments before merging.
