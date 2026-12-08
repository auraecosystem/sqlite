# Aura Ecosystem SQLite Integration Baseline

**Status:** Initial engineering baseline  
**Scope:** Read-only assessment and integration boundary; no SQLite engine changes  
**Base repository:** https://github.com/auraecosystem/sqlite  
**Baseline branch:** `Cplusplus-comment`  
**Baseline commit:** `137fd4fda27c3c0b64f80d8523996559dd20aebe`  
**Baseline commit date:** 2014-09-19  
**Declared SQLite version:** `3.8.7`

## 1. Verified repository facts

- The default branch is `Cplusplus-comment`.
- The repository contains the SQLite database engine source, tests, extensions, build scripts, and source-generation tools.
- The checked-in `VERSION` file declares `3.8.7`.
- The branch head is commit `137fd4fda27c3c0b64f80d8523996559dd20aebe`.
- The branch-head commit message contains Fossil origin identifier `72727b68cd07969165f1f0943cc7e1a265436653`.
- The checked-in `manifest.uuid` contains the same identifier. This establishes a consistent SQLite Fossil check-in identity for the branch head.
- The README describes an Autoconf/Make build, an MSVC NMAKE build, Tcl-assisted source generation, and a Tcl-dependent test target.

## 2. Important source areas

- `src/`: SQLite engine implementation and public-header template.
- `ext/`: bundled extensions, including FTS3 and R-Tree.
- `test/` and `mptest/`: regression and multi-process test material.
- `tool/`: source-generation, analysis, and test utilities.
- `Makefile.in`, `configure.ac`, `Makefile.msc`: legacy build configuration.

## 3. Engineering decision

Do not add LMLM memory semantics, agent state, embedding logic, or Aura-specific policy directly to SQLite's core engine.

Keep SQLite as an independently versioned embedded relational database engine. Implement Aura/LMLM behavior in a separate integration layer with explicit interfaces and migrations.

Proposed separation:

1. **SQLite engine:** upstream-compatible database engine and C API.
2. **LMLM persistence adapter:** connection lifecycle, prepared statements, transactions, schema migrations, and error mapping.
3. **Memory repository:** conversation records, agent state, provenance, and retention policy.
4. **Retrieval services:** full-text and optional vector retrieval, independently replaceable.
5. **Policy boundary:** authorization, tenant isolation, encryption/key handling, and audit events.

## 4. Upgrade policy

The current branch is a historical SQLite 3.8.7 snapshot. Do not use it as the production engine baseline for new LMLM deployments.

Before selecting a newer engine release:

- identify the exact upstream release/check-in and source archive;
- verify source identity and release metadata;
- record compiler, platform, and build configuration;
- run upstream regression tests and applicable security checks;
- compare the public C API and compile-time options needed by the adapter;
- document database-file compatibility and backup/rollback procedures.

Do not replace the existing historical branch or force-push over it. Keep any upgrade or integration work on dedicated branches.

## 5. Verification status

| Check | Result |
|---|---|
| Repository metadata and default branch | Verified through GitHub |
| Branch-head commit and date | Verified through GitHub |
| `VERSION` value | Verified: 3.8.7 |
| Fossil check-in ID consistency | Verified: commit message matches `manifest.uuid` |
| Source tree presence | Verified through repository contents |
| Local compilation | Not run |
| SQLite regression suite | Not run |
| Sanitizers / fuzzing | Not run |
| Production suitability | Not approved |
| LMLM adapter implementation | Not started |

## 6. Next implementation sequence

1. Select and pin a current upstream SQLite release/check-in.
2. Build and test that engine in a clean environment.
3. Create the separate LMLM SQLite adapter with a small, stable C API.
4. Add schema migrations and integration tests.
5. Benchmark realistic LMLM memory workloads before enabling optional FTS/vector components.

## 7. Non-goals for this baseline

- No edits to SQLite engine source.
- No claims of successful compilation or test execution.
- No production approval.
- No embedding or vector-search implementation inside SQLite core.
