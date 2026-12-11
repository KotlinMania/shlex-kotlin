# Immediate Actions - High-Value Files

Based on AST analysis, here are the concrete next steps.

## Summary

- **Files Present:** 1/2 (50.0%)
- **Function parity:** 21/26 matched (target 23) — 80.8%
- **Class/type parity:** 4/4 matched (target 4) — 100.0%
- **Combined symbol parity:** 25/30 matched (target 27) — 83.3%
- **Average inline-code cosine:** 0.19 (function body across 1 matched files)
- **Average documentation cosine:** 0.48 (doc text across 1 matched files)
- **Cheat-zeroed Files:** 0
- **Critical Issues:** 1 files with <0.60 function similarity
- **Needs Review:** 0 files with 0.60-0.84 function similarity
- **Excellent:** 0 files with >=0.85 function similarity

## Priority 1: Fix Incomplete High-Dependency Files

No incomplete high-dependency files detected.

## Priority 2: Port Missing High-Value Files

Critical missing files (>10 dependencies):

No missing high-value files detected.

## Detailed Work Items

Every matched file is listed below with function and type symbol parity.

### 1. bytes

- **Target:** `bytes.Shlex`
- **Similarity:** 0.19
- **Dependents:** 0
- **Priority Score:** 53008.1
- **Functions:** 21/26 matched (target 23)
- **Missing functions:** `test_invalid_utf8`, `test_split`, `test_lineno`, `test_quote`, `test_join`
- **Types:** 4/4 matched
- **Missing types:** _none_
- **Tests:** 0/5 matched

## Success Criteria

For each file to be considered "complete":
- **Similarity ≥ 0.85** (Excellent threshold)
- All public APIs ported
- All tests ported
- Documentation ported
- port-lint header present

## Reexport / Wiring Modules

These files match `reexport_modules` patterns in `.ast_distance_config.json`. They are filtered out of
normal priority and missing-file ladders because they are wiring
modules, not direct logic ports. Consult them for call-site routing;
do not treat them as the next implementation target by default.

### Missing

| Source | Expected target | Deps | Source path | Expected path |
|--------|-----------------|------|-------------|---------------|
| `lib` | `Lib` | 0 | `lib.rs` | `Lib.kt` |

