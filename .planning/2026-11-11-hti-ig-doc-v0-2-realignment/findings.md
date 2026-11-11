# Findings & Decisions

## Doc v0.2 vs v0.1 (docx modified 2026-11-11 14:58)
- F1 v0.2 history row: procedure codes -> filtered set on single ancestor (Imaging); Accession Number added. Binding text in s4.1/4.2/5.1 now "refer to Appendix 2"; App. 2 adds Procedure Codes: `http://hl7.org.nz/fhir/ValueSet/acc-hti-procedure`, descendants of 363679005, latest NZ Edition. s5 adds a Location table (ACC Facility ID required).

## Doc vs IG 0.2.0 (deviations fixed in 0.3.0)
- F2 IG used an enumerated 228-concept VS from the mapping workbook -> doc filter.
- F3 IG kept decline-reason-other and service-not-completed-other free text (workbook) -> not in doc.
- F4 hti-proc-6 (radiologist unless not-done) -> no such rule in doc.
- F5 SR.status fixed `active`/`completed` -> doc "likely value", not used by ACC.
- F6 Report delay comment cited workbook 5-business-day rule -> doc: optional, no rule.
- F7 Already matching: Appendix 2 code lists, accession slice + conditional, imaging technique 1..1 on DR, findings 1..1, conclusion 1..1, comparison 0..1, DOB 1..1, ACC IDs required, bundle cardinalities, hti-exit-1/-2, hti-srd-2.
- F8 Doc ambiguities kept as open issues: R5 types; NZ edition not pinnable; HPI mandatory (s3.5) vs tables (ACC only); performer no rule vs diagrams; bundle/correction semantics; findings as extension.

## Author responses to first feedback (relayed by user, 2026-11-11)
- C1 Procedure binding inconsistency: fixed in v0.2.
- C2 Stale reference v280926: requirements workbooks are background/history only -> not valid for this process.
- C3 Decline Location table: fixed.
- C4 Version history: fixed (v0.2).
- C5 Identifier systems: define in the IG; the doc need not carry everything.
