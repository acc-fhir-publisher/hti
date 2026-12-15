# Progress Log

## Session: 2026-11-18

### Current Status
- **Phase:** 1 - Requirements & Discovery
- **Started:** 2026-11-18

### Actions Taken
- Confirmed the repository already contains an HTI IG and existing 0.3.0 realignment history.
- Created successor planning files for the revised source document.
- Extracted the revised DOCX and identified v0.3 changes: Exit -> Report naming and Patient first/last name.
- Updated FSH canonicals, references, examples, profile constraints, documentation, and version to 0.4.0.
- User requested skill steps 7 and 7b only: Docker build, QA inspection, and local output extraction without push.
- User supplied alignment corrections: withdraw first-client-contact-attempt-date, rename ServiceRequest note context to Clinical Details, and describe service variance as conditionally mandatory.
- Removed the withdrawn extension, alias, profile slice, invariant, example usage, mapping row, and business-rule row.
- Updated ServiceRequest note context and made conditional variance wording explicit in the invariant, mapping, terminology, and business-rules pages.

### Test Results
| Test | Expected | Actual | Status |
|------|----------|--------|--------|
| `sushi -s .` | 0 errors, 0 warnings | 0 errors, 0 warnings | PASS |
| `git diff --check` | No whitespace errors | No output | PASS |
| Generated Report example inspection | Report canonical and Patient name present | Both present | PASS |
| Docker image build | Image builds successfully | `hti-fhir-ig:latest`, image `061789c0c148...` | PASS |
| Publisher QA | 0 errors and 0 broken links | 0 errors, 41 warnings, 0 broken links | PASS |
| Extracted site | Site copied locally with renamed pages and rendered tables | 1,162 files; 0 old Exit files; 0 raw table paragraphs | PASS |
| Corrected SUSHI compile | 0 errors, 0 warnings | 0 errors, 0 warnings; 10 extensions | PASS |
| Corrected Publisher QA | 0 errors and 0 broken links | 0 errors, 41 warnings, 0 broken links | PASS |
| Withdrawn-reference scan | No withdrawn extension or old wording | No matches in source/output | PASS |

### Delivery
- Extracted the verified image site to `output/`.
- No commit or push was performed.

### Errors
| Error | Resolution |
|-------|------------|
| Docker wrapper could not start: `/bin/bash` missing | Use `docker build -t hti-fhir-ig .` directly. |
