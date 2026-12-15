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

## Deployed root redirect failure
- The live root URL serves a redirect stub with `data-langs="en"` and loads `assets/js/lang-redirects.js`.
- The deployed script references an undefined global `langs` variable and never reads the `data-langs` attribute.
- The script also has an unconditional `return` inside its language loop, which prevents fallback handling after the first non-match.
- This is a defect in `fhir2.base.template` 0.1.0, not a browser or `build.fhir.org` routing issue.
- A persistent child-template override should read supported languages from `document.body`, select the browser match or first language, and use `window.location.replace`.
- A direct child-template JavaScript override is not viable: Publisher 3.0.11 rejects local templates containing `.js` unless `-trust-template` is granted, and hosted CI cannot safely derive that trust from the IG repository.
- The redirect must therefore be fixed with Publisher-supported configuration or HTML-only output, not custom template JavaScript.
- Publisher source confirms redirect HTML is generated by `PublisherGenerator` and intentionally puts language codes in `body[data-langs]`; its comment explicitly says `lang-redirects.js` reads languages from the body.
- The Publisher repository does not ship that JavaScript implementation; the active base template supplies it. Therefore the mismatch is a defect in the released `fhir2.base.template` 0.1.0 asset.
- `PublisherGenerator.makeLangRedirect` always generates the root stub when language-folder mode is active; it provides no redirect target or HTML meta-refresh configuration hook.
- The remaining supported avenue is to determine whether omitting the i18n parameters selects Publisher single-language mode, which would generate pages directly at the root and avoid the broken redirect entirely.
- Publisher language-folder behavior is controlled by the template's "new multi-language format" setting (`isNewML()`), not merely by the IG's `i18n-default-lang` parameter.
- In that mode, Publisher unconditionally generates root redirect wrappers and emits actual pages under each language returned by `allLangs()`.
- Removing `i18n-default-lang` alone would not select root-page generation and may leave the mandatory default language undefined; it is not a valid flattening solution.
- The base template declares `"multilanguage-format": true` in its composed `config.json`; this is the switch that causes root wrappers plus `/en/` pages.
- A possible HTML-only solution is for the child template to override that switch to `false` and remove the now-unneeded i18n parameter, but it must be tested carefully because the fhir2 layouts use language-specific placeholders.
- The root-only trial confirmed the concern: Jekyll failed because fhir2 layouts and shared fragments contain `{{[lang]}}` placeholders that Publisher only resolves in new multilingual mode.
- Flattening output is therefore a template migration, not a one-line configuration change; disabling the flag on fhir2 0.1.0 produces invalid templates.
- The package registry now lists `fhir2.base.template` 1.1.1 as latest, published 9 Dec 2026; this project is pinned to obsolete 0.1.0.
- A base-template upgrade is the supported path most likely to fix the redirect asset without making the local child template untrusted.
- Inspection confirms 1.1.1 fixes `lang-redirects.js`: it reads `body[data-langs]`, returns only after a match, preserves query/hash suffixes, and falls back to the first language.
- Version 1.1.1 also includes CSP-first page framing and a plain `<body>`, superseding the project's local CSP and event-handler workarounds.
- Its profile-history layout no longer has the duplicate unclosed heading that motivated the local 0.1.0 override.
- Version 1.1.1 also fixes the malformed profile/extension layout paragraphs and adds escaping and current Publisher scripts.
- The five local overrides (`fragment-pagebegin`, `searchform`, profile, extension, and profile-history layouts) are now stale workarounds for 0.1.0 defects. Removing them allows the maintained 1.1.1 implementations to supply the redirect, CSP, event-handler, and layout fixes together.
- The 1.1.1 build uses the corrected redirect script and root stub as expected.
- Its stricter artifact-index validation exposed six pre-existing duplicate titles where CodeSystems and ValueSets share the same display title. These must be disambiguated before the upgrade is clean.
- After disambiguating titles, the 1.1.1 build completes with 0 errors, 70 warnings, 56 info, and 0 broken links.
- The generated redirect asset is the corrected 1.1.1 implementation and no reported inline event handlers remain in rendered HTML.
- Browser execution of the generated root URL successfully navigated from `/` to `/en/` and loaded the full IG home page.
- `fhir2.base.template` remains intentionally language-folder based; the supported outcome is a working root redirect, not root-flattened content.
- Local output from 1.1.1 omits the conditional CSP meta because `site.data.fhir.csp` is populated by CI only. CSP-first compliance must be checked in the composed template source locally; the live hosted build injects the value.

## Live republish comparison
- The live `assets/js/lang-redirects.js` now contains the corrected 1.1.1 implementation and defines `langs` from `body[data-langs]`.
- The reported `langs is not defined` stack matches the previous cached script, not the JavaScript currently served at the URL. Browser caching is the leading cause.
- The published branch commit is `c435ffb` ("Fix redirect issue") and its local package dependency is correctly pinned to 1.1.1.
- Hosted QA uses Publisher 3.0.11 and shows the updated build timestamp, so the republish itself completed.
- A fresh browser session successfully redirects the live root URL to `/en/`; the remaining failure is definitively a stale browser-cache issue.
- The four new hosted warnings are exactly the unused generated HTML fragments `ip-statements.xhtml`, one cross-version-analysis variant, one dependency-table variant, and `globals-table.xhtml`.
- Hosted QA also reports a separate repository-script error for `_build.sh`, `build-publish.sh`, and `docker-build.sh`; this is not one of the four new warnings and was hidden from Docker QA by `.dockerignore`.
- The 1.1.1 base template consumes language-suffixed fragment variants (for example `globals-table-en.xhtml`); Publisher also emits unsuffixed/alternative variants and warns that those are unused.
- The custom header append does not replace base header behavior and is unrelated to these fragment warnings.
- Publisher 3.0.11 deliberately tracks four fragment groups and emits these warnings when no member of a group is referenced.
- The project has an empty `input/ignoreWarnings.txt`; no prior suppressions account for the difference.
- Only the globals fragment has an explicit consumer in fhir2 1.1.1 (`fragment-artifacts-table.html`), and that consumer targets a language-suffixed file. The warnings likely concern legacy unsuffixed/alternative fragments emitted for compatibility rather than missing IG content.
- Publisher writes both language-suffixed and unsuffixed compatibility copies, then warns when none of each tracked fragment group is referenced from produced HTML.
- The current generated site does not reference these fragments outside QA itself, so the warnings are real according to Publisher tracking even if the underlying content is optional.
- Template 1.0.0 still has the broken redirect and inline body handler; it is not usable.
- Template 1.1.0 contains the redirect/CSP/body fixes. Version 1.1.1 mainly adds artifact-table and Liquid-template changes, so testing 1.1.0 is a reasonable way to determine whether the four warnings are a 1.1.1 regression.
- A controlled 1.1.0 build produces the same four fragment warnings, proving they are Publisher 3.0.11 compatibility-fragment warnings rather than a 1.1.1 regression.
- The warnings can be safely listed in `input/ignoreWarnings.txt`: they describe unused alternative/unsuffixed generated fragments, not missing business content.
- Exact suppressions reduce the verified local warning count from 70 to 66 while retaining 0 errors and 0 broken links.
- The final build remains on fhir2 1.1.1 and contains the corrected `data-langs` redirect implementation.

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
