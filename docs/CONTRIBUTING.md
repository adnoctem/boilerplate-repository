# Ad Noctem Collective - `{{repository}}` Repository Contributing Guidelines

How to build, test and change `{{repository}}`. Read the [Architecture][architecture] for how the project is put together.

## 🧰 Prerequisites

- [pre-commit][precommit] and [Bun][bun], for the hooks every commit runs.
- [libsh][libsh] 0.9.0, for the shell scripts, with `LIBSH_DIR` set to its `lib` directory. The Makefile works without it and then prints plain text.

## 🗂️ Repository Layout

{{What each top-level directory holds.}}

## ⚒️ Building and Testing

Run `make help` for every target. `make env` sets up the development environment and `make teardown` removes it; `make lint` and `make format` run the
linting and formatting hooks. Before committing, run `pre-commit run --all-files`, and run it again after a hook modifies files until two runs in a row are
clean.

## ℹ️ Commit Message Format

Commits follow [Conventional Commits][conventional_commits], with one addition: the body opens with objective bullet points. Every line wraps at 72
columns.

```text
<type>(<scope>): <summary>

- <objective change>
- <objective change>

<one objective paragraph: why the change was needed>

Fixes #<issue>
BREAKING CHANGE: <what breaks and how to migrate>
```

### Header

The type is lowercase, the summary imperative and lowercase, with no trailing period.

| Type       | Use                                  |
| ---------- | ------------------------------------ |
| `feat`     | A new feature                        |
| `fix`      | A bug fix                            |
| `docs`     | Documentation only                   |
| `refactor` | A change that neither fixes nor adds |
| `test`     | Tests only                           |
| `build`    | The build system or dependencies     |
| `ci`       | The CI configuration                 |
| `chore`    | Anything else that does not release  |

The type decides the release: `feat` releases a minor version and `fix` a patch, and while the project is 0.x a breaking change releases a minor version.
Split mixed work into separate commits.

### Scopes

| Scope       | Covers             |
| ----------- | ------------------ |
| `{{scope}}` | {{What it covers}} |

### Body

Required for every type except `docs`. The bullets state what changed; the closing paragraph states why. Neither narrates how the change was found.

### Footer

Footers hold only `Fixes #<issue>` and `Closes #<issue>` references and `BREAKING CHANGE: <what breaks and how to migrate>`.

## ✅ How to Contribute

1. Open an issue describing the problem before a large change.
2. Fork the repository and create a branch for one logical unit of work.
3. Make the change, update the documentation in the same commit, and run the checks above.
4. Open a pull request whose title is a valid commit header. Add commits rather than force-pushing while it is under review.

<!-- File references -->

[architecture]: ARCHITECTURE.md

<!-- Third-party -->

[precommit]: https://pre-commit.com/
[bun]: https://bun.sh/
[libsh]: https://github.com/adnoctem/libsh
[conventional_commits]: https://www.conventionalcommits.org/en/v1.0.0/
