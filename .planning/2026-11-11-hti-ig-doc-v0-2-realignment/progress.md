# Progress Log

## Session: 2026-11-11

### Actions Taken
- Re-extracted docx to `~/.hermes/cache/scratch/hti-rev2/`; diffed vs v0.1 extract (F1).
- FSH: procedure VS filter (in `hti-terminology.fsh`); deleted `vocabulary/hti-procedure-vs.fsh` and `scripts/gen-procedure-vs.py`; removed 2 "other" extensions + aliases + hti-srd-1/hti-proc-4/hti-proc-6; SR.status unfixed; new `definitional/acc-naming-systems.fsh` (3 NamingSystems); report delay comment; CS "other" definitions no longer demand free text; version 0.3.0.
- Pages: index, mapping, business-rules, terminology, identifiers, open-issues (12 issues + 31-concept table; doc-vs-workbook table removed per author C2).
- Docker build 3 started.

### Test Results
| Test | Expected | Actual | Status |
|------|----------|--------|--------|
| SUSHI | 0/0 | 0 errors, 0 warnings | pass |
| Docker IG Publisher | 0 errors | 0 errors, 41 warnings, 0 broken links (was 31 errors in 0.2.0) | pass |
- User decisions: keep IG-level checks (DM4); keep HPI mandatory for now (DM3).
