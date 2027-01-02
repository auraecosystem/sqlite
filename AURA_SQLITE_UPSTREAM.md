# Aura SQLite upstream validation baseline

**Selected upstream release:** SQLite 3.55.0  
**Release date:** 2026-12-07  
**Official source archive:** `sqlite-src-3550000.zip`  
**Official download:** `https://www.sqlite.org/2026/sqlite-src-3550000.zip`  
**SHA3-256:** `1f452f4ec87773effe57e6cb21a437383b90837d4ad68873de3cecca3c193f0f`  
**Official SQLite source mirror:** `https://github.com/sqlite/sqlite`

## Why this release

SQLite's official release history identifies 3.55.0 as the latest release on 2026-12-07. The release includes security-hardening and correctness changes, query-planner and performance improvements, and additional regression tests. The release log also publishes the source identifier and a SHA3-256 digest for the amalgamation.

This project pins the complete canonical source archive by its published SHA3-256 digest. The archive is verified before extraction or compilation.

## Validation workflow

The workflow in `.github/workflows/sqlite-upstream-validation.yml`:

1. Installs compiler, Tcl, archive, and Python prerequisites on Ubuntu 24.04.
2. Downloads the official SQLite 3.55.0 canonical source archive.
3. Verifies the archive against the published SHA3-256 digest.
4. Configures the source with `--enable-all`.
5. Builds SQLite and its command-line shell.
6. Runs the SQLite regression test target.

The workflow is deliberately self-contained and does not depend on third-party GitHub Actions.

## Integration boundary

This is an upstream validation lane, not yet a vendoring or replacement operation. The historical `Cplusplus-comment` branch remains preserved. LMLM-specific persistence, schema, memory, and retrieval behavior must live in a separate adapter rather than in SQLite engine internals.

## Acceptance criteria

- The archive checksum matches the pinned official digest.
- Configuration completes successfully.
- The SQLite library and shell compile successfully.
- The upstream regression test target exits successfully.
- The resulting CI run and logs are reviewed before treating this release as an approved integration baseline.

## Current status

The release and published archive digest have been identified from SQLite's official release/download information. The CI workflow has been added, but no build or regression result is claimed until GitHub Actions completes successfully.
