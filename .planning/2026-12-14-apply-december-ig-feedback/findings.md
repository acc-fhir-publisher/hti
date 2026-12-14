# Findings & Decisions

## Initial constraints
- The user requested source updates, a Docker build, and generated output on disk.
- Nothing is to be pushed.
- Existing worktree changes are present in `Dockerfile` and `Requirements-fromNarrative.json`; preserve them.
- Follow `acc-fhir-ig-authoring/SKILL.md`, including Docker QA inspection and extracting `/usr/share/nginx/html` to `output/`.
- The authoritative home-page replacement content is in `HTI IG Home page.docx`.
- `SC HTI - FHIR Alignment.docx` remains in the project root but all references to that document must be removed from the IG.

## Source discovery
- Navigation references `open-issues.html` in `input/includes/menu.xml`; `sushi-config.yaml` also registers `open-issues.md`.
- The home page names the alignment document and links to Open Issues.
- `profiles.md` contains the unwanted parenthetical status values.
- `business-rules.md` lists `hti-text-max-1000`; the invariant is defined in `input/fsh/definitional/acc-metadata.fsh` and applied by three string-valued extensions.
- SC identifiers occur in the mapping table and FSH profile/extension descriptions and short labels.
- `mapping.md` currently has an SC ID first column, an HTI field second column, and rows whose two applicability columns are both `-`.
- Terminology content and vocabulary descriptions also link or refer to the alignment document/Open Issues and must be made standalone after that page is removed.

## Home page document
- The DOCX provides a complete replacement home-page narrative: Introduction, About High Tech Imaging, Purpose, submission types, FHIR resource model, and a "How to Read This Guide" table.
- Replacing `index.md` with this content inherently removes the old Scope/Out of scope sections and all three Change History sections.
- The extracted DOCX tables require Markdown formatting with blank lines before them to satisfy the authoring guide.

## Mapping interpretation
- "Both columns" refers to the Report and Decline applicability columns: remove rows where both values are `-`.
- The resulting table columns should be Business Label, Report, Decline, and FHIR element.
- Remove the SC-ID traceability prose and the reused-ID footer because the SC ID column is being removed.
- Rename the page title/navigation label from the current Business-to-FHIR Mapping/Mapping wording to Business Mapping.
- `menu.xml` contains both the Mapping and Open Issues items; update/remove them there.
- The unwanted "status = active/completed" annotations occur only in the ServiceRequest bullet on `profiles.md` and can be removed without changing profile constraints.
- Removing `hti-text-max-1000` requires deleting its invariant definition and the three `obeys` rules on non-core service description, adverse event type, and imaging technique.
- Extension descriptions contain both SC identifiers and a FHIR Alignment citation; rewrite them as standalone business descriptions.
- ServiceRequest child profiles also encode "Typically active/completed" in generated profile short descriptions; remove those rules so the source comments disappear throughout the IG.
- Procedure references to `status = completed` are actual invariants/conditional rules, not the "likely value" comments, and should remain.
- Participant, ServiceRequest, Procedure, and DiagnosticReport short labels contain SC identifiers; remove only the parenthetical traceability text while preserving the user-facing labels.
- DiagnosticReport has an additional FHIR Alignment citation in the report-delay comment; replace it with a standalone optionality statement.
- `business-rules.md` cites the alignment document and combines the stale text-length invariant with the valid date invariant; make the introduction standalone and retain only `hti-date-not-in-future`.
- `terminology.md` contains two alignment-document references and an Open Issues link; state the relevant policy directly without those references.
- Follow-up source search found two additional alignment-document citations in `identifiers.md` and `acc-naming-systems.fsh`; both can be rewritten without changing requirements.

## Build setup
- The existing multi-stage Dockerfile runs SUSHI and the IG Publisher, verifies `output/en/index.html`, and serves the generated output from the image.
- The image tag is `hti-fhir-ig`; generated output must be copied from `/usr/share/nginx/html` after QA inspection.
- The first build's only QA error was caused by build-only scripts/programs copied into `/ig`; excluding them through `.dockerignore` reduced the build context and produced a clean Publisher run.
- The rebuilt Publisher summary is 0 errors, 333 warnings, 57 info, and 0 broken links.
- Rendered checks confirm the new home-page headings, Business Mapping navigation/title, and Business Label table header.
- Remaining rendered `status = completed` text belongs to Procedure invariants and accession-number requirements, not the removed likely-value comments.

## Requirements
-

## Research Findings
-

## Technical Decisions
| Decision | Rationale |
|----------|-----------|

## Issues Encountered
| Issue | Resolution |
|-------|------------|

## Resources
-
