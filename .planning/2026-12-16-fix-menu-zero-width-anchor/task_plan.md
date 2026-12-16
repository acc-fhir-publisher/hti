# Task Plan: Fix Publisher Menu Anchor Spacing

## Goal
Prevent Publisher-generated menu line anchors from creating visible spacing while preserving the Support dropdown and Download IG link.

## Next Step
No further action; deliver the verified worktree changes without committing.

## Current Phase
Phase 7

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

### Phase 6: Fixing Dropdown Anchor Spacing
- [x] Compare generated HTI and ICP navigation markup
- [x] Hide generated anchors inside nested dropdown items
- [x] Rebuild and verify the dropdown
- **Status:** complete

### Phase 7: Delivery
- [x] Review final worktree
- [x] Preserve no-commit requirement
- **Status:** complete

## Decisions Made
| Decision | Rationale |
|----------|-----------|
| Hide only named anchors under top-level navbar items | These are Publisher line-location anchors, not authored links; the selector leaves real menu links and dropdown items unchanged. |
| Apply the rule in the active `htiTemplate` stylesheet | Docker excludes the local `template/` directory, while deployed `colours.css` comes from `htiTemplate`. |

## Errors Encountered
| Error | Resolution |
|-------|------------|
| Menu `<style>` outside root element | Removed it and tested an in-menu style; Publisher strips that style, so the final rule uses the active template stylesheet. |
| Nested Support trigger | Reverted after browser screenshot showed the trigger styling/caret broke. |
