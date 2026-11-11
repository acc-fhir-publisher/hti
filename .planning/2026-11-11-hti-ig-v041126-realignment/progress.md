# Progress

## 2026-11-11
- Reviewed updated `/mnt/s/hti` docs vs IG (findings F1–F29).
- Created this set (successor to 2026-10-16-hti-fhir-ig); `.active_plan` moved here.
- User: "do both" → IG update + author feedback.

### Commands
```bash
S=~/.hermes/skills/integration/acc-fhir-ig-authoring/scripts/extract_office.py
O=~/.hermes/cache/scratch/hti-rev; mkdir -p $O; cd /mnt/s/hti
for f in "SC HTI - FHIR Alignment.docx" "SC HTI Data Points DRAFT v041126.xlsx" \
  "SC HTI Mapping - HTIS to SNOMED Procedure Code.xlsx" "SC HTI HTML Mocks/Requirements for HTI PDF Creation.xlsx"; do
  python3 -I $S "$f" $O; done
```

### IG changes applied (uncommitted)
- New `scripts/gen-procedure-vs.py` -> generated `input/fsh/vocabulary/hti-procedure-vs.fsh` (228 concepts, 10 unmapped listed in header).
- `hti-terminology.fsh`: CS/VS renamed `acc-hti-procedure-status-reason`, App. 2 codes, `infrastructure-issue`; variance + delay codes per App. 2; placeholder procedure VS removed.
- `aliases.fsh`: status-reason aliases, `$v2-0203`, `$hti-imaging-technique`; variance-other alias removed.
- Procedure: accession slice (ACSN) + hti-proc-7; note 0..0; hti-proc-5 removed; hti-proc-6 = performer only.
- DiagnosticReport: imagingTechnique 1..1; delay-reason comment (not API-enforced).
- Extensions: + acc-hti-imaging-technique; - acc-hti-service-variance-reason-other; findings/comparison no 1000-char cap (xlsx: 1-2 pages/paragraphs).
- Participants: HPI slices 1..1; Patient.birthDate 1..1; hti-pat-1 removed.
- Examples: codes from new VS (41333006 requested, 90523008 delivered), HPI CPNs, accession, imaging technique, separate stopped report.
- Pages: index (0.2.0 change list), mapping, business-rules, terminology, identifiers, open-issues (23 items).
- Version 0.2.0 / date 2026-11-11 (sushi-config + metadata RuleSet).
- SUSHI: 0 errors, 0 warnings (42 resources).
- `author-feedback.md` drafted in this set (sent to Stephen; local file deleted 2026-11-11, responses recorded as C1–C5 in the doc-v0-2 set findings).
- Docker build started: log `~/.hermes/cache/scratch/hti-docker-build.log`.

### Docker build 1 (2026-11-11)
- Exit 0. qa.txt: err 31, warn 59, info 54, broken links 0. Examples: 0 errors.
- All 31 errors = ValueSet/acc-hti-procedure unknown SNOMED codes (tx International 20250201): 17 UK, 7 US, 4 NL, 1 ns 1000202, 2 newer International. Kept per source (DM8); listed in open-issues.md (#22 + table), findings F26 refined, author-feedback updated.
- Warnings: 5 "no examples for extension", searchform.html template noise (same class as Oct build).
- Rebuild started (log `~/.hermes/cache/scratch/hti-docker-build2.log`) to pick up page edits.

### Docker build 2 (2026-11-11)
- Exit 0. qa.txt: err 31, warn 59, info 54, broken links 0; 0 errors other than the 31 unknown procedure codes. No `<p>|` table-render failures.
- output/ re-extracted from the image (627 changed/untracked paths in git status incl. output). Nothing committed.
