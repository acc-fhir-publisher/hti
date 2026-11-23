# Findings & Decisions

## Requirements
- User selected updating the existing `hti-fhir-ig` repository in place.
- The alignment document was modified on 2026-11-18 and is the source to compare against the current IG.
- Alignment v0.3 renames the HTI Exit profile/bundle/submission to HTI Report.
- Alignment v0.3 requires Patient first and last name for Inbound Docs API mapping.

## Research Findings
- Existing IG was version 0.3.0 and aligned to the prior v0.2 document.
- Existing FSH used `HtiExitBundle` / `acc-hti-exit-bundle` and `HtiServiceRequestExit` / `acc-hti-servicerequest-exit`.
- Existing Patient profile required DOB but did not constrain a name.
- Revised document retains the prior FHIR R4 model and other profile constraints.

## Technical Decisions
| Decision | Rationale |
|----------|-----------|
| Rename the profile and canonical IDs from Exit to Report | The revised document explicitly renames the submission/profile and source terminology should be reflected in canonical resources. |
| Require one official Patient name with family and at least one given name | Implements the revised first/last-name requirement while preserving a FHIR R4-compatible HumanName model. |
| Bump IG version to 0.4.0 | The prior IG version 0.3.0 implemented alignment v0.2; the revised v0.3 document is a new IG revision. |

## Issues Encountered
| Issue | Resolution |
|-------|------------|
| First SUSHI compile emitted a duplicate-name warning for `hti-report-1` | Renamed bundle invariants to `hti-report-bundle-1` and `hti-report-bundle-2`; rerun produced 0 warnings. |

## Resources
- `SC HTI - FHIR Alignment.docx` in the repository root is untracked and must remain outside git.
