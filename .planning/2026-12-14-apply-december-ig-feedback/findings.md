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

## Hosted build CSP failure
- The hosted Publisher rejects `Bundle-hti-referral-decline.change.history.html` because `<head>` does not begin with the required Content-Security-Policy meta element.
- Initial searches of HTML/XML/JSON/Markdown found no source occurrence, so the generator is likely in a custom template file with another extension.
- The project has a custom `htiTemplate/layouts/layout-profile-history.html` override, while non-profile `*.change.history.html` pages appear to be generated by the base `fhir2` template.
- Generated output contains both profile-history and change-history pages, so the fix must cover the base layout used by ordinary resource history pages, not only the existing profile-history override.
- The custom template depends on `fhir2.base.template` 0.1.0 and currently overrides only profile, extension, and profile-history layouts.
- `layout-profile-history.html` delegates page framing to `fragment-pagebegin.html`; CSP behavior therefore originates in the base template's shared page-begin/head fragments or in an unoverridden ordinary-history layout.
- The composed base template's `template/includes/fragment-pagebegin.html` opens `<head>` and immediately emits the content-type meta tag; it has no CSP meta tag.
- The generated failing page confirms `<meta http-equiv="Content-Type">` is currently first in `<head>`, exactly matching the hosted Publisher rejection.
- Redirect pages generated directly by the Publisher already use a conditional CSP meta tag; the defect is specifically the template-framed language pages.
- The hosted error specifies the exact template form: `<meta http-equiv="Content-Security-Policy" content="{{site.data.fhir.csp}}"/>` must be the first element inside `<head>`.
- The appropriate fix is a custom-template override of `fragment-pagebegin.html`, preserving the base fragment while inserting that exact meta element before the existing content-type tag. This applies consistently to every template-framed page.
- A no-cache Docker build downloaded the current Publisher and completed with 0 errors, 333 warnings, 57 info, and 0 broken links.
- The formerly failing `Bundle-hti-referral-decline.change.history.html` now has the CSP meta element immediately after `<head>`.
- The local Publisher does not populate `site.data.fhir.csp`, so local output shows an empty `content` value; the hosted Publisher supplies the CSP value. The template source uses the exact Liquid expression required by the hosted error.
- A sweep of all 248 rendered language HTML files found one standalone exception: `searchform.html`, which bypasses `fragment-pagebegin.html`.
- Added a custom `searchform.html` override using the exact explicit CSP string the hosted error requires for pages supplied as-is.
- The final rebuild completed with 0 errors and 0 broken links; both the reported change-history page and standalone search page now begin their heads with the appropriate CSP meta elements.

## Hosted build inline-handler failure
- The shared `fragment-pagebegin.html` override contains `<body onload="document.body.style.opacity='1'">`, inherited from `fhir2.base.template` 0.1.0.
- That single source line propagates to 248 generated language HTML pages.
- The hosted Publisher now rejects inline event-handler attributes and recommends `data-fhir-action`.
- No CSS rule sets the document body to opacity 0; the handler only forces the default opacity value and can be removed without a replacement action.
- The generated `fhir-publisher-scripts.js` provides delegated actions for interactive controls, but there is no need to introduce an action for this redundant visual assignment.
- Existing local QA includes script-hardening warnings from the old base template, but the reported hard failure is specifically the inherited inline `onload` attribute.
- Rebuilding after removing `onload` completed with 0 errors and reduced warnings from 333 to 86, confirming the handler had generated one warning on nearly every language page.
- The formerly failing page now renders a plain `<body>` element.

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
