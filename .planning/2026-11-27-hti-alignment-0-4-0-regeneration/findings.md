# Findings & Decisions

## Requirements
- Alignment document is version 0.4 dated 27 Nov 2026.
- HPI identifiers must be clearly mandatory and should be inherited from official HPI profiles.
- Report bundle practitioners: 2..2 when Procedure.status is not-done; 2..3 otherwise.
- Referral Decline bundle practitioners: 1..1.
- Remove all references to the HTIS-to-SNOMED mapping workbook and remove Open Issues sections 8.2 and 8.3.
- Preserve FHIR R4 implementations for R5 terminology/element names in the document.

## Research Findings
- Current IG already uses R4-compatible `locationReference`, `performedDateTime`, and string `DiagnosticReport.conclusion`.
- Current report and decline bundle profiles use `practitioner 1..*`; examples have one practitioner in not-done and decline.
- Current `open-issues.md` contains the obsolete workbook section and mapped-concept table.
- Installed NZ base package `fhir.org.nz.ig.base#3.0.0` contains `NzPatient`, `NzPractitioner`, `NzOrganization`, and `NzLocation`, but no Hpi* StructureDefinitions.
- Current profiles already require ACC and HPI identifier slices at 1..1; documentation needs to distinguish those local constraints from inherited official HPI definitions.

## Technical Decisions
| Decision | Rationale |
|----------|-----------|
| Update all alignment references from v0.3 to v0.4.0 | The supplied source document is authoritative for this regeneration. |
| Add a bundle invariant requiring two practitioners for not-done reports | It directly implements section 4.8 while allowing the 2..3 non-not-done range. |
| Add a second practitioner to the not-done example | It must conform to the corrected 2..2 report bundle cardinality. |

## Issues Encountered
| Issue | Resolution |
|-------|------------|
| Official Hpi* profiles are not present in the configured NZ base dependency | Do not invent unavailable parent canonicals; retain compilable Nz* parents and explicitly document the limitation while keeping HPI slices mandatory. |

## Resources
- `SC HTI - FHIR Alignment.docx` (local source, version 0.4)
