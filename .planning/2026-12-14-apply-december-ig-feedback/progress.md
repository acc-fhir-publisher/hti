# Progress Log

## 2026-12-14
- Created isolated plan `2026-12-14-apply-december-ig-feedback`.
- Read the ACC FHIR IG authoring guidance.
- Recorded pre-existing worktree changes and the requested feedback.
- Extracted `HTI IG Home page.docx` to session scratch storage.
- Located all initial alignment-document, status, invariant, SC identifier, and Open Issues references.
- Validated the task plan structure successfully.
- Replaced the home page with the supplied DOCX content.
- Updated navigation and mapping content, removed the Open Issues page, removed stale invariant usage, and cleaned profile traceability/status commentary.
- A follow-up search found and removed two additional alignment-document citations.
- First Docker build completed, but QA contained one repository-layout error for scripts/programs copied into `/ig`.
- Updated `.dockerignore` to keep build-only scripts, the root Publisher JAR, and authoring guidance out of the IG source tree inside the image.
- Rebuilt `hti-fhir-ig` successfully: Publisher reported 0 errors and 0 broken links.
- Extracted `/usr/share/nginx/html` from the image to repository `output/`.
- Confirmed the rendered home page and Business Mapping page contain the requested replacement content.
- Verified the rendered site contains no alignment-document, SC-ID, stale invariant, likely-status, or Open Issues references.
- Verified `open-issues.html` is absent, the index and mapping tables render as HTML, and no raw pipe-table paragraphs remain.
- Verified Scope and Change History headings are absent from both source and rendered home pages.
- Ran `git diff --check` successfully. No commit or push was performed.

## 2026-12-14 root redirect follow-up
- Inspected the live `build.fhir.org` root, root HTML, redirect script, and English page.
- Confirmed the root does not redirect because `lang-redirects.js` references an undefined `langs` variable.
- Added a child-template redirect script that reads `data-langs`, selects the browser language with an English fallback, and preserves the requested page name.
- Docker build rejected that approach because JavaScript makes the local template untrusted; removed the override and changed direction to an HTML-only or Publisher-supported fix.
- Cloned the public Publisher source into session scratch and traced redirect-page generation.
- Confirmed Publisher generates `body[data-langs]` and expects the base template's redirect script to read that attribute.
- Trialled root-only template configuration; build failed on unresolved language placeholders, proving fhir2 0.1.0 cannot be flattened through configuration alone.

## 2026-12-14 event-handler follow-up
- Added phases 9-11 for the hosted Publisher rejection of `body onload`.
- Located the handler in the shared page-begin fragment; it is reproduced in all 248 language HTML pages.
- Removed the redundant `body onload` attribute; body opacity was not otherwise suppressed, so no replacement action is required.
- Docker rebuild completed with 0 errors and 0 broken links; warnings dropped from 333 to 86.
- Spot-checked the reported change-history page and confirmed it now renders `<body>` without an event handler.
- Re-extracted the rebuilt image to `output/`.
- Swept all 248 `output/en/*.html` files: 0 inline event-handler attributes and 0 CSP-first-in-head failures.
- Ran `git diff --check` successfully. No commit or push was performed.

## 2026-12-14 CSP follow-up
- Added phases 6-8 for the hosted Publisher CSP failure.
- Confirmed the error concerns generated change-history HTML and is not directly present in ordinary HTML/XML/JSON/Markdown sources.
- Added a custom `fragment-pagebegin.html` override with the exact CSP meta element required by the Publisher as the first element in `<head>`.
- Verified the override is byte-for-byte equivalent to the composed base fragment after removing the single inserted CSP line.
- Completed a no-cache Docker build with the latest Publisher: 0 errors and 0 broken links.
- Verified the previously failing change-history page starts its `<head>` with the required CSP meta tag.
- Added the standalone search page CSP override after the rendered-page sweep identified it as the sole exception.
- Final Docker rebuild completed with 0 errors and 0 broken links; spot checks confirmed both CSP variants.
- Re-extracted the final image site to `output/`.
- Validated all 248 rendered `output/en/*.html` files: 0 pages with a non-CSP first head element.
- Ran `git diff --check` successfully. No commit or push was performed.

## Session: 2026-12-14

### Current Status
- **Phase:** 1 - Requirements & Discovery
- **Started:** 2026-12-14

### Actions Taken
- Inspected `fhir2.base.template` 1.1.1 and confirmed it fixes the redirect, CSP, body handler, and previously overridden layout defects.
- Upgraded the template dependency from 0.1.0 to 1.1.1.
- Removed five superseded local workaround files so the maintained base-template implementations are used.
- First 1.1.1 build confirmed the fixed redirect but reported six duplicate artifact-title errors.
- Disambiguated terminology artifact titles consistently with `Code System` and `Value Set` suffixes.
- Clean 1.1.1 rebuild completed with 0 errors and 0 broken links.
- Re-extracted the upgraded image site to `output/`.
- Served the root page locally and verified in a real browser that `/` redirects to `/en/`.
- Stopped the temporary local HTTP server after validation.
- Corrected the final CSP verification after confirming local builds do not populate the CI-only CSP value.
- Excluded the stale host `template/` scratch directory from verification; Docker composes its template inside the build image.

## 2026-12-14 live republish follow-up
- Added phases 15-17 after the republished site continued serving the broken redirect and reported four new QA warnings.
- Confirmed the live redirect asset is the corrected 1.1.1 script; the browser console error references the previously cached implementation.
- Confirmed branch commit `c435ffb` includes the 1.1.1 template dependency.
- Verified the live root redirects successfully in a fresh browser session.
- Retrieved live `qa.txt` and identified the four new warnings as unused template-generated fragments.
- Compared template 1.1.0: redirect remains fixed but the same four warnings remain, isolating them to Publisher fragment tracking.
- Restored latest template 1.1.1 and added exact suppressions for the four confirmed compatibility-fragment warnings.
- Final Docker build completed with 0 errors, 66 warnings, and 0 broken links; none of the four fragment warnings remain.
- Re-extracted the final image site to `output/`.

### Test Results
| Test | Expected | Actual | Status |
|------|----------|--------|--------|

### Errors
| Error | Resolution |
|-------|------------|
