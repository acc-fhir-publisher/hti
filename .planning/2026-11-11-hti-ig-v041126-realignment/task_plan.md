# Task Plan: HTI IG realignment to current source docs (Nov 2026)

> **CLOSED 2026-11-11.** Superseded by `.planning/2026-11-11-hti-ig-doc-v0-2-realignment/` (doc-first, FHIR Alignment v0.2). DM1 (xlsx conflicts kept as co-source) and the enumerated procedure VS are superseded there.

> Successor to `.planning/2026-10-16-hti-fhir-ig/` (IG built 16 Oct from the earlier alignment draft + Data points v141026).

## Goal
Bring `hti-fhir-ig` into line with the current HTI source set in `/mnt/s/hti` (FHIR Alignment v0.1 27 Oct / modified 10 Nov, Data Points DRAFT v041126, HTIS→SNOMED mapping xlsx, HTML mocks) and produce feedback for the doc author (Stephen Pepper) on the defects and doc↔xlsx conflicts found.

## Scorecard (review snapshot 2026-11-11)

| Area | Count | Notes |
|---|---|---|
| Doc changes the IG must adopt | 10 | findings F1–F10 |
| Doc defects (still / new) | 4 | F11–F14 |
| Doc ↔ xlsx conflicts | 9 | F15–F23 |
| SNOMED mapping | 229 SCTIDs / 132 items; 10 unmapped; 26 REVIEW | F24–F27 |
| Mocks / PDF reqs | 2 | F28–F29 |

## Current Phase
Phase 6

## Phases

### Phase 0: Decisions gate
- [x] Approach: update the existing IG in place (no recreate); doc is authoritative for the FHIR model, xlsx conflicts go to open issues (DM1)
- [x] Do both the IG update and the author-feedback draft (user: "do both")
- **Status:** complete

### Phase 1: Terminology
- [x] Rename statusReason CS/VS to `acc-hti-procedure-status-reason` (doc App. 2 URL); codes `client-did-not-attend`, add `infrastructure-issue`
- [x] Variance codes → `appropriateness`, `referrer-discussion`, `protocol-change`, `incorrect-referral`, `service-unavailable`, `other`
- [x] Delay code `report-correction-required` → `correction-required`
- [x] Enumerate ACC HTI Procedure VS from SNOMED mapping Final List (228 SCTIDs; generator script `scripts/gen-procedure-vs.py`)
- **Status:** complete

### Phase 2: Profiles + extensions
- [x] Procedure: accession-number identifier slice (type v2-0203#ACSN) 0..1, required when completed; drop `note` (imaging technique)
- [x] DiagnosticReport: new `acc-hti-imaging-technique` extension 1..1; reportDelayReason comment = optional, not API-enforced
- [x] Remove `service-variance-reason-other` extension + hti-proc-5
- [x] Keep status-reason-other and decline-reason-other (xlsx EOS API perspective still needs them; DM3)
- [x] HPI identifiers mandatory on Organization / Practitioner / Location (doc s3.5; DM4)
- [x] Patient birthDate 1..1; drop hti-pat-1
- [x] Invariants updated (proc-2/3 code lists, new proc-acsn rule)
- **Status:** complete

### Phase 3: Examples + pages
- [x] Examples use codes from the enumerated VS, carry HPI ids, accession number, imaging technique on the report
- [x] Pages: index, mapping, business-rules, terminology, identifiers, open-issues (re-baselined)
- [x] Version 0.2.0, date 2026-11-11
- **Status:** complete

### Phase 4: Build + verify
- [x] SUSHI 0 errors / 0 warnings
- [x] Docker IG Publisher build: err 31 (all unknown SNOMED codes in acc-hti-procedure, DM8), warn 59, broken links 0; examples 0 errors
- [x] Extract output/ to disk (tracked per repo convention)
- **Status:** complete

### Phase 5: Author feedback
- [x] Draft `author-feedback.md` in this set for Stephen Pepper (doc defects, doc↔xlsx conflicts, SNOMED gaps, mock defects)
- **Status:** complete

### Phase 6: Hand-over
- [ ] Commit / push — only on user request
- **Status:** pending

## Next Step
Phase 6: user review; commit/push on request (`git add -A input scripts .planning output` + `git add -f` for new output files). Send author-feedback.md to Stephen Pepper.

## Decisions Made
| # | Decision | Rationale |
|---|---|---|
| DM1 | Doc (FHIR Alignment) authoritative for the FHIR model; xlsx-only requirements → open issues | Same rule as the 16 Oct set |
| DM2 | Update IG in place, version 0.2.0 | Structure still valid; changes are additive/renames |
| DM3 | Keep free-text "other" extensions for status reason + decline reason; drop variance-other | Doc silent; xlsx EOS API perspective lists the first two as needed, variance-other as "Not needed" |
| DM4 | HPI identifiers 1..1 on Org/Practitioner/Location | Doc s3.5 "proposed approach"; xlsx SC-005/007/009 agree; SC-035/040 "either" logged as conflict |
| DM5 | Procedure VS = explicit enumeration of mapping Final List (not is-a 363679005) | Doc s3.4 "constrained ACC HTI Procedure Value Set"; mapping workbook now exists |
| DM6 | Keep R4 types (CodeableConcept code, locationReference, performedDateTime, string conclusion) | IG is R4; doc still uses R5 names |
| DM8 | Keep the 31 procedure concepts the tx server rejects (accept 31 QA errors) rather than drop them | Source fidelity; dropping would silently remove procedures; raised with author (open issue 22) |
| DM7 | No "Client reason" variance code, no "Withdrawn" decline reason | Only in xlsx; raise with author |

## Errors Encountered
| Error | Attempt | Resolution |
|-------|---------|------------|
| qa.txt 31 errors: unknown SNOMED codes in acc-hti-procedure VS | 1 | Kept (DM8); documented as open issue 22; rebuild for page changes |
