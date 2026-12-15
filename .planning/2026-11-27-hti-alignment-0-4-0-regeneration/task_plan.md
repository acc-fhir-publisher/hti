# Task Plan: Regenerate HTI IG from Alignment 0.4.0

## Goal
Regenerate the FHIR R4 IG content and profiles to reflect the 0.4.0 alignment document.

## Next Step
Review the regenerated output and close the task.

## Current Phase
Phase 1

## Phases

### Phase 1: Requirements & Discovery
- [x] Understand user intent
- [x] Identify constraints
- [x] Document in findings.md
- **Status:** complete

### Phase 2: Planning & Structure
- [x] Define approach
- [x] Create project structure
- **Status:** complete

### Phase 3: Implementation
- [x] Execute the plan
- [x] Write to files before executing
- **Status:** complete

### Phase 4: Testing & Verification
- [x] Verify requirements met
- [x] Document test results
- **Status:** complete

### Phase 5: Delivery
- [x] Review outputs
- [x] Deliver to user
- **Status:** complete

## Decisions Made
| Decision | Rationale |
|----------|-----------|
| Keep FHIR R4 element mappings | The IG is explicitly R4; R5 names in the alignment document must map to R4 equivalents. |
| Keep NZ base parents while constraining HPI slices | The installed `fhir.org.nz.ig.base#3.0.0` package exposes Nz* profiles, not Hpi* profiles; changing parents to unavailable canonicals would break SUSHI. |
| Enforce report practitioner range as 2..3 plus a not-done invariant | FHIR profile cardinality cannot express the status-dependent minimum directly. |

## Errors Encountered
| Error | Resolution |
|-------|------------|
| `extract_office.py` failed on Windows cp1252 output encoding | Re-extracted the DOCX with a UTF-8 helper without modifying repository source. |
