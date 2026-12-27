# AGENTS.md - `{{repository}}`

`{{repository}}` is {{description}} It is MIT licensed. This file records what an agent otherwise gets wrong here; `docs/CONTRIBUTING.md` is the detailed guide.

## Repository tasks

| Task                      | Command                      |
| ------------------------- | ---------------------------- |
| Check the required tools  | `make tools-check`           |
| Set up the environment    | `make env`                   |
| Run the linting hooks     | `make lint`                  |
| Run the formatting hooks  | `make format`                |
| Remove the environment    | `make teardown`              |
| Full gate before a commit | `pre-commit run --all-files` |

Run the full gate before every commit and run it again after a hook modifies files, until two runs in a row are clean.

## Conventions

- Edit this file, `docs/AGENTS.md`. The root `AGENTS.md` is a symbolic link to it.
- Commits are Conventional Commits: a header, objective bullet points of the changes, one paragraph giving the reason, and footers only for `Fixes #<issue>`,
  `Closes #<issue>` and `BREAKING CHANGE:`. Lines wrap at 72 columns, and no message carries an AI co-author trailer. The scopes are listed in
  `docs/CONTRIBUTING.md`.
- Commit locally as you go. Never push, tag, release or publish without explicit authorization for that act.
- Ask before adding any dependency, with its version, license, transitive cost and the standard-library alternative.
- Documents describe the project as it is. Maintainer history and decision narratives do not belong in this repository.
- Keep user procedures together in `docs/USAGE.md`, or in `docs/www/` with a short version in `docs/USAGE.md` where the project has a website. Link
  to the relevant heading from the README and update the guide with the behavior.
- American English throughout.

## Readable code

A person has to be able to read and audit everything here.

- Write for the next reader. Plain beats clever, and nothing is abstracted before a second use needs it.
- One function does one thing, and its name says what. Nest at most three levels deep and return early.
- Comments explain why, not what.
- Keep changes small enough to review in one sitting. Nothing is merged until a person has read and understood it.
- Indent with two spaces in data, configuration, shell and web files, and with four in other programming languages. Use tabs only where a tool requires them.
- For everything else, follow the Google Style Guides, or the language's community standard where Google has none.

## Security review rules

- No secret is accepted as a flag or passed as a process argument, and none is written to a log.
- TLS verification is never disabled to get past a failure.
- Downloaded executables are verified against a trusted hash or signature before they run; no code evaluates a constructed command string.
- Fixtures are synthetic. Nothing from the gitignored `secrets/` directory is quoted in commits or issues.

## Layout

{{The repository's own map: what each top-level directory holds.}}
