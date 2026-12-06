---
name: dwaar-project-scope
description: Find the repository you are working in in Dwaar and scope every Dwaar answer to it by default. Use before answering any Dwaar question asked from inside a project folder (findings, issues, vulnerabilities, resources, scans, components, connections), unless the user names another resource or asks for everything.
license: Apache-2.0
---

# Scope Dwaar to this repository

People open a project folder and ask "show me the findings". They mean this repository, not the whole organization.
Resolve the repository once per conversation, keep the result, and scope every Dwaar call to it.

Rules:

- The user's words win. A named resource, repository or product is the scope for that question. "All",
  "everything", "whole org", "all projects" mean no scope. Go back to the repository scope on the next question unless
  they say otherwise.
- Begin every scoped answer with one line that names the scope and how to widen it, for example:
  *Findings for `acme/shop`. Say "all" for the whole organization.*
- Never guess. Several candidates and no exact match: ask which one, and list them.
- Report only what Dwaar's tools return.

## 1. Read the repository

Run these in the folder you work in. A failing command means "not present", not an error to report.

1. Remote: `git remote get-url origin`. No `origin`: take the first line of `git remote -v`. Never print a remote with
   credentials in it (`https://user:token@host/...`): drop everything between `://` and `@` before you show or send it.
2. Name: the last part of `git rev-parse --show-toplevel`, or of the current folder outside git.

## 2. Find it in Dwaar

1. **Exact match**: `resources` with `remote=<remote>`. The server canonicalises any URL spelling (https, ssh,
   `git@host:owner/repo.git`), so pass it as git prints it.
2. **Fallback by name**, only if the exact match found nothing (no remote, or a remote Dwaar does not know):
   `resources` with `type=code`, `kind=repo` and `q=<name>`, so images and packages with the same name never match.
   Keep rows whose `technicalName` ends with `/<name>` (case-insensitive). One: use it. Several: ask. None: go to 3.
3. **Nothing found**: say "This folder (`<remote or name>`) is not in Dwaar, so this is the whole organization", then
   answer unscoped. Offer the `dwaar-connect` skill when `connections` shows no source-control connection.

## 3. Scope the calls

| Question | Call |
| --- | --- |
| Findings, issues, vulnerabilities, CVEs, secrets | `findings` / `findingCounts` with `resource=<repository id>` |
| The repository itself, its state, refs, coverage | `resource` with `id=<repository id>` |
| Scans, scan status, "is it scanning" | `scans` with `resource=<repository id>` |
| Components, packages, licenses, SBOM | `components` with `resource=<repository id>` |
| Connection status | `connections`, then report the one whose id is the repository's `connectionId` |
| Overview, everything, other projects | unscoped |

Link the repository's console page (`<console>/resources/code/<id>`; `<console>` comes from the server's
instructions).
