# Task Plan: HTI FHIR Implementation Guide

> **Successor 2026-11-11:** realignment to the revised source docs is tracked in `.planning/2026-11-11-hti-ig-v041126-realignment/`.

## Goal
Build an ACC High Tech Imaging (HTI) FHIR R4 IG (FSH/SUSHI + IG Publisher), modelled on the ICP IG (/mnt/s/icp), implementing "SC - High Tech Imaging - FHIR Alignment.docx" v0.1, in a private GitHub repo.

## Current Phase
Phase 5

## Phases

### Phase 1: Requirements review
- [x] Extract FHIR Alignment doc (docx -> md)
- [x] Extract coded sets + data requirements from SC HTI Data points DRAFT v141026.xlsx
- [x] Survey ICP IG structure/conventions
- **Status:** complete

### Phase 2: Scaffold
- [x] sushi-config, ig.ini, .gitignore, workflow, build script (ICP pattern)
- **Status:** complete

### Phase 3: Conformance resources
- [x] Aliases, metadata rulesets, CodeSystems/ValueSets
- [x] Extensions
- [x] Resource profiles
- [x] Bundle profiles (HTI Exit, HTI Referral Decline) + invariants
- [x] Examples
- **Status:** complete

### Phase 4: Narrative pages + build
- [x] Page content
- [x] SUSHI compiles with 0 errors
- **Status:** complete

### Phase 5: Publish
- [x] Private GitHub repo + push (Garret-Besser_accnz/hti-fhir-ig)
- Full IG Publisher build: dropped per user ("no need to build the ig")
- **Status:** complete

## Next Step
Create private GitHub repo Garret-Besser_accnz/hti-fhir-ig and push; then review open issues with doc author (Stephen Pepper).

## Decisions Made
| Decision | Rationale |
|----------|-----------|
| FHIR R4 4.0.1 | Match ICP + NZ base; doc uses R5 types (CodeableReference) absent in R4 |
| Canonical http://hl7.org.nz/fhir, ids prefixed acc-hti- | Same convention as ICP (acc-icp-*) |
| Patient/Practitioner/Organization/Location based on fhir.org.nz.ig.base NzX profiles | NHI/HPI IG packages not on packages.fhir.org; revisit |
| Bundle.type = collection | Doc silent; submission semantics are API design (out of scope) |
| Decline/variance/delay codes from xlsx Coded sets v141026; Procedure status->statusReason from doc s3.6 | Doc authoritative for mapping; xlsx only source enumerating those codes |
| Repo /mnt/s/hti-ig separate from /mnt/s/hti source docs | Keep ~25MB draft business docs out of git |

## Errors Encountered
| Error | Attempt | Resolution |
|-------|---------|------------|
| pandoc/unzip/openpyxl/java missing | 1 | Parsed docx/xlsx with stdlib zipfile; installed fsh-sushi via npm; IG Publisher build left to CI |
| Java validator PKIX errors | 1 | Built truststore from system CA; run abandoned - user said no IG build needed |
