# Findings: HTI IG realignment (review 2026-11-11)

## Sources (in `/mnt/s/hti`, business docs not in git)
- `SC HTI - FHIR Alignment.docx` — version table v0.1 27 Oct 2026 (Stephen Pepper); file modified 10 Nov
- `SC HTI Data Points DRAFT v041126.xlsx` — Coded sets, Data requirements & validations, EOS API Perspective
- `SC HTI Mapping - HTIS to SNOMED Procedure Code.xlsx` (new, 10 Nov) — Final List, HTIS SNOMED mapping, Raw list, SNOMED Imaging Procedure Codes (9,671)
- `SC HTI HTML Mocks/` — 5 HTML PDF mocks + `Requirements for HTI PDF Creation.xlsx` (19 Oct)
- Extracts: `~/.hermes/cache/scratch/hti-rev/` via `acc-fhir-ig-authoring/scripts/extract_office.py` (scratch, pruned after 24h)

## A. Doc changes the IG must adopt
- F1 App. 2 statusReason codes: `client-did-not-attend` (IG `did-not-attend`); VS URL `http://hl7.org.nz/fhir/ValueSet/acc-hti-procedure-status-reason`.
- F2 `infrastructure-issue` added under both not-done and stopped (s3.6 + App. 2).
- F3 Variance codes: `appropriateness`, `referrer-discussion`, `protocol-change`, `incorrect-referral`, `service-unavailable`, `other` (IG used longer codes).
- F4 Delay code `correction-required` (IG `report-correction-required`).
- F5 Imaging technique = DiagnosticReport extension `imaging-technique` 1..1 (IG had Procedure.note.text).
- F6 Procedure.identifier accession-number slice 0..1, type ACSN (v2-0203), conditionally required for status=completed.
- F7 HPI identifiers proposed mandatory alongside ACC ids (s3.5).
- F8 Patient.birthDate 1..1 (IG had NHI-or-DOB invariant).
- F9 Free-text "other" extensions (decline-other, not-completed-other, variance-other) no longer in the doc.
- F10 Decline bundle Location 1..1 now consistent (old issue #3 resolved); decline-other 1..1 and the `service-service-stopped-other-reason` typo removed (old #4, #5 moot).

## B. Doc defects
- F11 R5 types remain: `CodeableReference` (SR.code, SR.location), `Procedure.occurrenceDateTime` (R4 `performed[x]`), `DiagnosticReport.conclusion` typed markdown (R4 string).
- F12 References cite `SC HTI Detailed Requirements DRAFT v280926.xlsx`; current workbook is Data Points v041126.
- F13 Procedure binding inconsistent: Exit s4.1 "descendant of 363679005"; Decline s5.1 "refer to Appendix 2" — App. 2 has no procedure VS.
- F14 Still v0.1 with one history row despite content changes after 27 Oct.
- F14a Decline section has no Location resource table (5.x) although bundle requires Location 1..1.

## C. Doc ↔ xlsx conflicts
- F15 Cardinality: xlsx SC-012/013/014/027/030 allow 1..many requested/delivered codes with Body Side arrays; doc = one procedure per pathway, laterality in the SNOMED code.
- F16 "Other" free text: doc drops; xlsx EOS API Perspective needs Status Reason – Other and Decline Reason – Other ("Yes"); variance-other "Not needed".
- F17 xlsx variance code "Client reason" not in doc.
- F18 Report delay reason: xlsx SC-039 optional, "API not to enforce"; old IG text said API-enforced on create.
- F19 Facility: xlsx SC-007 conditional (when service delivered); doc 1..1 in both bundles.
- F20 Not-completed reasons: xlsx has "Client could not tolerate" (vs Claustrophobia), marks Unable to contact client / Supplier cancelled "n/a ?".
- F21 Decline reasons: xlsx adds "Withdrawn" (also Referral Outcome Withdrawn); doc does not.
- F22 Adverse event: SC-043 "must be from agreed code set" vs coded-sets sheet "now free text" (xlsx self-contradiction); doc = string.
- F23 Report comparison: xlsx SC-044 mandatory if report; doc 0..1. SC IDs duplicated in xlsx (SC-026 ×6; SC-005..009, SC-012..014, SC-017, SC-023/024, SC-041/042/044, SC-051 reused) — unreliable keys. Practitioner ids: SC-035/040 "ACC Provider ID **or** HPI-CPN" vs SC-009 "ACC **and** HPI".

## D. SNOMED mapping workbook
- F24 Final List: 253 rows, 228 unique SCTIDs (the review's "229" counted the `?` placeholder), 132 service items; every mapped SCTID is in the workbook's imaging list.
- F25 10 items unmapped (`?`): R80, R90, R91, T94, T98, N40, U51, S30, S31, S85. 26 REVIEW rows in HTIS SNOMED mapping (e.g. T92 Leg Lengths → spine scanogram 714150002; U58 → generic echo 40701008).
- F26 ~~Many SCTIDs are US/CA extension concepts that may be rejected~~ **Refined after build 2026-11-11:** IG Publisher (tx, SNOMED International 20250201) rejects 31 concepts across 13 items (R03, R54, R74, R76, T13, T47, T54–T59, U53): 17 UK (`…1000000…`), 7 US (`…1000119…`), 4 NL (`…1000146…`), 1 namespace 1000202, 2 International newer than 20250201 (1404668006/1404669003). Most US/CA concepts were accepted. List in `input/pagecontent/open-issues.md`.
- F27 Mapping is many-to-many (R41/R41GP, R43/R43GP, R53/R53GP share SCTIDs): service item code cannot be derived from SNOMED; X26 Non-core has no SNOMED row although SC-029 depends on X26.

## E. Mocks / PDF requirements
- F28 Referral Decline mock is headed "HTI Exit Submission" with Submission Type "HTI Exit" (copy-paste).
- F29 Mocks show Client Name and Initial/Correction flag — not in payload; matches open questions in `Requirements for HTI PDF Creation.xlsx` (enrichment of client name; conditional fields). IG has no correction marker (Bundle.identifier 0..1).
