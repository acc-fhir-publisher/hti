# Progress Log

## Session: 2026-11-27

### Current Status
- **Phase:** 1 - Requirements & Discovery
- **Started:** 2026-11-27

### Actions Taken
- Extracted and reviewed the version 0.4 alignment document.
- Inspected current FSH profiles, bundle examples, documentation, and installed NZ base package.
- Updated bundle cardinalities/invariant, examples, documentation, and version references.
- SUSHI build passed with 0 errors and 0 warnings.
- Docker Java 17 Publisher build completed successfully; fresh output was extracted.
- Final Docker Publisher build completed with QA `err = 0`; fresh output was extracted after fixing HPI identifier slice matching and local HPI resource metadata.
- Generated bundle snapshots verified report practitioner `2..3` and decline practitioner `1..1`.
- Rendered Open Issues page contains no workbook, 8.2, or 8.3 references.

### Test Results
| Test | Expected | Actual | Status |
|------|----------|--------|--------|
| SUSHI | 0 errors, 0 warnings | 0 errors, 0 warnings | Pass |
| Docker IG Publisher | Successful build | Completed successfully | Pass |
| Report bundle cardinality | practitioner 2..3 | 2..3 | Pass |
| Referral decline cardinality | practitioner 1..1 | 1..1 | Pass |
| Open Issues rendered page | No obsolete workbook/8.2/8.3 references | 0 matches | Pass |
| Final Publisher QA | 0 errors | `err = 0` (84 non-blocking warnings) | Pass |

### Errors
| Error | Resolution |
|-------|------------|
| Office extraction helper uses platform default encoding and failed on cp1252 | Used a UTF-8 extraction command for analysis only. |
| Local Java 8 could not run Publisher class version 61 | Used the repository Docker build with Java 17. |
| Publisher examples did not match inherited HPI identifier slices | Constrained ACC identifiers and examples to `use = #official`, matching the official HPI discriminators. |
| Local HPI Organization/Location resources had canonical ID/narrative mismatches | Corrected resource IDs and removed stale generated Location narrative before the final build. |
