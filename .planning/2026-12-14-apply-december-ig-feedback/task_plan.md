# Task Plan: Apply December IG Feedback

## Goal
Update the HTI FHIR IG from the supplied feedback and home-page document, build it with Docker, and extract the generated site to disk without pushing changes.

## Next Step
Deliver the completed changes and verification summary to the user.

## Current Phase
Phase 5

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
