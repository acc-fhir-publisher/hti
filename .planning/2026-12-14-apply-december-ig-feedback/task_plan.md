# Task Plan: Apply December IG Feedback

## Goal
Update the HTI FHIR IG from the supplied feedback and home-page document, build it with Docker, and extract the generated site to disk without pushing changes.

## Next Step
Deliver the live redirect diagnosis and verified QA warning suppressions.

## Current Phase
Phase 17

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

### Phase 12: Root Redirect Investigation and Fix
- [x] Confirm the deployed redirect failure and identify its cause
- [x] Upgrade to the fixed base template and remove superseded local workarounds
- **Status:** complete

### Phase 13: Root Redirect Build Verification
- [x] Rebuild and re-extract the IG
- [x] Execute the generated root page and verify navigation to `/en/`
- [x] Re-run Publisher and security checks
- **Status:** complete

### Phase 14: Root Redirect Fix Delivery
- [x] Review the final diff and report the verified behavior
- **Status:** complete

### Phase 15: Live Republish Investigation
- [x] Compare live redirect asset with local/generated versions
- [x] Inspect the four new hosted QA warnings
- [x] Confirm the published branch contains the intended template upgrade
- **Status:** complete

### Phase 16: Live Republish Fix and Verification
- [x] Apply precise suppressions for confirmed compatibility-fragment warnings
- [x] Rebuild and verify redirect plus warning baseline
- [x] Re-extract `output/`
- **Status:** complete

### Phase 17: Live Republish Delivery
- [x] Review final changes and report republish expectations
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
| Child-template JavaScript override made the template untrusted | Removed the JS file; investigate an HTML-only redirect or Publisher-supported configuration instead. |
| Disabling `multilanguage-format` caused unresolved `{{[lang]}}` placeholders | Revert the trial; fhir2 layouts require language-folder mode throughout. |
| Combined template/plan patch partially failed on stale checklist text | Template changes applied; inspected the plan and applied only the remaining planning updates. |
| Template 1.1.1 reported six duplicate artifact titles | Disambiguate CodeSystem and ValueSet titles, then rebuild. |
| Initial generic title replacements matched CodeSystems before ValueSets | Corrected with artifact-specific context: `Code System` and `Value Set` suffixes. |
| Local CSP sweep expected CI-injected meta tags in local output | Corrected verification to inspect CSP-first ordering in the composed template; `site.data.fhir.csp` is populated only on CI. |
| Host `template/` directory was stale because Docker builds run in the image | Verify the downloaded 1.1.1 package source pinned by `package.json`, not host build scratch. |
