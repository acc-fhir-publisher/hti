# Task Plan: HTI IG update from revised alignment document

## Goal
Update the existing HTI FHIR R4 IG to match the revised alignment document, regenerate its artifacts, and verify the build.

## Next Step
User review; regenerated output is local and remains unpushed.

## Current Phase
Complete

## Phases

### Phase 1: Requirements & Discovery
- [x] Understand user intent: update the existing HTI IG in place
- [x] Identify constraints: alignment document is authoritative; business documents remain outside git
- [x] Extract and inspect the revised alignment document
- [x] Document differences in findings.md
- **Status:** complete

### Phase 2: Planning & Structure
- [x] Define targeted changes from the revised requirements
- [x] Update the successor plan with implementation scope
- **Status:** complete

### Phase 3: Implementation
- [x] Apply targeted FSH and page changes
- [x] Keep source document untracked
- **Status:** complete

### Phase 4: Testing & Verification
- [x] Run SUSHI/build checks
- [x] Verify generated outputs and markdown table rendering
- [x] Document test results
- **Status:** complete

### Phase 5: Delivery
- [x] Review worktree changes
- [x] Summarize updates and validation; do not commit unless requested
- **Status:** complete

### Phase 6: Docker build and Publisher QA
- [x] Build the `hti-fhir-ig` Docker image
- [x] Inspect `qa.txt` for Publisher errors and verify the generated site
- **Status:** complete

### Phase 7: Extract generated site
- [x] Replace local `output/` with the site from the built image
- [x] Verify extracted output and leave it unpushed
- **Status:** complete

### Phase 8: Regenerate from alignment corrections
- [x] Remove withdrawn first-client-contact-attempt-date references
- [x] Update Clinical Details and conditional variance wording
- [x] Rebuild and verify generated output
- **Status:** complete

## Decisions Made
| Decision | Rationale |
|----------|-----------|

## Errors Encountered
| Error | Resolution |
|-------|------------|
| `bash ./docker-build.sh` failed because `/bin/bash` is unavailable on this Windows host | Run the wrapper's effective command directly with PowerShell: `docker build -t hti-fhir-ig .` |
