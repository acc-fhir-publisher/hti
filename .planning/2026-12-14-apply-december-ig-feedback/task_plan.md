# Task Plan: Apply December IG Feedback

## Goal
Update the HTI FHIR IG from the supplied feedback and home-page document, build it with Docker, and extract the generated site to disk without pushing changes.

## Next Step
Deliver the verified inline event-handler fix.

## Current Phase
Phase 11

## Phases

### Phase 1: Requirements & Discovery
- [x] Understand user intent
- [x] Identify constraints
- [x] Inspect affected source files and extracted DOCX content
- [x] Document discoveries in findings.md
- **Status:** complete

### Phase 2: Planning & Structure
- [x] Map each feedback item to precise source edits
- [x] Preserve unrelated worktree changes
- **Status:** complete

### Phase 3: Implementation
- [x] Update home, navigation, mapping, and profile content
- [x] Remove stale document, status, invariant, scope, history, SC, and open-issues references
- **Status:** complete

### Phase 4: Testing & Verification
- [x] Run targeted source checks
- [x] Build the IG with Docker
- [x] Inspect QA errors and generated pages
- [x] Extract the generated site to output/
- **Status:** complete

### Phase 5: Delivery
- [x] Review worktree and output persistence
- [x] Deliver concise summary without pushing
- **Status:** complete

### Phase 6: CSP Error Investigation and Fix
- [x] Identify the template path generating `*.change.history.html`
- [x] Add Publisher-compliant CSP metadata as the first element in `<head>`
- **Status:** complete

### Phase 7: CSP Build Verification
- [x] Rebuild the IG with the current Publisher
- [x] Verify change-history pages and Publisher QA
- [x] Re-extract the verified site to `output/`
- **Status:** complete

### Phase 8: CSP Fix Delivery
- [x] Review the final diff and report the verified fix
- **Status:** complete

### Phase 9: Event Handler Investigation and Fix
- [x] Locate inline event handlers in persistent template sources and generated pages
- [x] Replace prohibited handlers using Publisher-compatible markup
- **Status:** complete

### Phase 10: Event Handler Build Verification
- [x] Rebuild the IG
- [x] Sweep rendered HTML for inline event handlers
- [x] Verify Publisher QA and re-extract `output/`
- **Status:** complete

### Phase 11: Event Handler Fix Delivery
- [x] Review the final diff and report the verified fix
- **Status:** complete

## Decisions Made
| Decision | Rationale |
|----------|-----------|
| Use an isolated named plan | Existing repository contains multiple completed and incomplete plans. |
| Treat existing Dockerfile and Requirements-fromNarrative.json changes as user-owned | They predate this task and must not be reverted. |
| Remove rows where Report and Decline are both `-` | Those are the two applicability columns described by the feedback. |
| Remove likely status commentary from narrative and generated profile metadata | The comments are not business constraints and should not appear anywhere in the IG. |
| Retain genuine completed-status business rules | They govern Procedure validation and are unrelated to the likely-value comments. |

## Errors Encountered
| Error | Resolution |
|-------|------------|
| `init-session.ps1 -Name` was rejected | Re-ran the script with the task name as its positional argument. |
| Publisher QA reported committed scripts/programs copied into `/ig` | Excluded build-only scripts, the root Publisher JAR, and the authoring skill from the Docker context; rebuild required. |
| Rendered CSP sweep found standalone `searchform.html` bypassed the shared fragment | Added a custom content override with the explicit CSP required for pages supplied as-is. |
| `gh search code` could not run because GitHub CLI is unauthenticated | Continue with local template/CSS prior art and public web sources if needed. |
| BusyBox `grep` rejected GNU `--include` during image-wide sweep | Use PowerShell over the extracted HTML for the definitive file-filtered check. |
