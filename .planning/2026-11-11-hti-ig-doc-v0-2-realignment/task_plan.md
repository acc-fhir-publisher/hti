# Task Plan: HTI IG realignment to FHIR Alignment v0.2 (doc-first)

> Successor to `2026-11-11-hti-ig-v041126-realignment` (IG 0.2.0, b627dd0). That set treated Data Points v041126 as a co-source; this one treats the alignment doc as the only source.

## Goal
hti-fhir-ig 0.3.0 matches *SC HTI - FHIR Alignment and Profiling* v0.2 (11 Nov 2026); workbook-only constructs removed; Docker build checked; output regenerated.

## Next Step
Wait for the user to ask for commit/push.

## Current Phase
Complete

## Phases

### Phase 1: Doc diff + doc-first gap analysis
- [x] Re-extract docx (modified 14:58 11 Nov) and diff vs v0.1 extract (F1)
- [x] Element-by-element doc vs FSH check (F2–F8)
- **Status:** complete

### Phase 2: IG changes
- [x] Procedure VS -> filter is-a 363679005; delete generated VS + `scripts/gen-procedure-vs.py`
- [x] Remove decline-reason-other / service-not-completed-other extensions, hti-srd-1, hti-proc-4
- [x] Remove hti-proc-6 (radiologist rule)
- [x] Unfix ServiceRequest.status (doc: "likely value")
- [x] NamingSystems for ACC Vendor/Provider/Facility IDs (author: IG defines them)
- [x] Report delay comment reduced to doc wording
- [x] Pages: index (0.3.0 changes), mapping, business rules, terminology, identifiers, open issues
- [x] Version 0.3.0; SUSHI 0 errors / 0 warnings
- **Status:** complete

### Phase 3: Build + verify
- [x] Docker IG Publisher build: err 0, warn 41, info 53, broken links 0 (qa copy `~/.hermes/cache/scratch/hti-qa3.txt`)
- [x] All 4 example bundles 0 errors against the filter VS
- [x] Extracted output/; no `<p>|` tables; VS page shows is-a 363679005; 3 NamingSystem pages
- **Status:** complete

### Phase 4: Delivery
- [x] Committed + pushed to main: f5ebfa3 (0.3.0) + 064f15c (new NamingSystem output pages; output/ is gitignored, new files need `git add -f`)
- **Status:** complete

## Decisions Made
| Decision | Rationale |
|----------|-----------|
| DM1 FHIR Alignment v0.2 is the only source; workbooks are background | User direction; author: "nothing from those references valid to this process now" |
| DM2 Procedure VS = intensional filter, NZ edition not pinned | Doc App. 2; pinning NZ edition risks tx errors in the build (open issue 3) |
| DM3 Keep HPI identifiers mandatory | Doc s3.5 proposed approach; tables only say ACC (open issue 4). **User agreed keep as-is for now (2026-11-11); open issue stays** |
| DM4 Keep non-conflicting IG checks (hti-sr-1, date-not-in-future, text max 1000), labelled (IG) | Harmless; not contradicted by doc. **User confirmed keep (2026-11-11)** |
| DM5 IG defines ACC identifier systems as NamingSystems | Author: "fine to leave those to be defined in the IG" |
| DM6 Keep mapping-workbook gaps as open issues | Still basis for supplier HTIS->SNOMED mapping |

## Errors Encountered
| Error | Resolution |
|-------|------------|
| SUSHI warn: unused RuleSet param `title` | Removed param |
