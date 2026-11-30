This Implementation Guide defines the HL7 FHIR R4 representation of **High Tech Imaging (HTI)** submissions from contracted suppliers to ACC.

It implements *SC HTI - FHIR Alignment and Profiling* **v0.4.0 (27 Nov 2026)**, which is the primary source for this guide. Earlier requirements workbooks are not part of this guide.

> **Status: DRAFT (0.4.0).** Several design points are still open - see [Open Issues](open-issues.html).

### Scope
- HTI Report and HTI Referral Decline submission bundles
- Resource profiles, extensions, value sets and validation rules
- NZ base (NhiPatient/HPIPractitioner/HPIOrganization/HPILocation) with mandatory NHI/HPI and ACC identifiers
- Patient first name and last name for Inbound Docs API mapping

### Out of scope
API design, authentication/authorisation, EOS persistence, downstream reporting and document (PDF) management.

### Core resources

| Resource | HTI usage |
|---|---|
| [ServiceRequest](StructureDefinition-acc-hti-servicerequest.html) | Referral received and requested imaging procedure |
| [Procedure](StructureDefinition-acc-hti-procedure.html) | Imaging procedure delivered, stopped or not done |
| [DiagnosticReport](StructureDefinition-acc-hti-diagnosticreport.html) | Radiology report metadata/content |
| [Patient](StructureDefinition-acc-hti-patient.html) | Client (first name, last name and DOB mandatory; NHI optional) |
| [Organization](StructureDefinition-acc-hti-organization.html) | HTI supplier |
| [Practitioner](StructureDefinition-acc-hti-practitioner.html) | Referrer, radiologist, report provider |
| [Location](StructureDefinition-acc-hti-location.html) | Facility |

### Changes in 0.4.0 (FHIR Alignment v0.4.0)
- Renamed the HTI Exit submission/profile to HTI Report.
- Patient now requires a name with given and family names for Inbound Docs API mapping.
- Patient now inherits from the Health NZ `NhiPatient` profile; the name is marked as preferred (`iso21090-preferred`) instead of `use = official`.
- Corrected bundle practitioner cardinalities and made the HPI identifier requirement explicit.

### Changes in 0.3.0 (FHIR Alignment v0.2)
- ACC HTI Procedure value set uses the document's filter: all SNOMED CT descendants of 363679005 |Imaging (procedure)|.
- Removed the free-text extensions *Referral Decline Reason - Other* and *Service Not Completed Reason - Other* and their invariants (not in the document).
- Removed the rule requiring a radiologist unless not-done (not in the document).
- ACC Vendor/Provider/Facility identifier systems defined as NamingSystem resources (no longer placeholders).
- ServiceRequest.status is no longer fixed (document: required by FHIR, not used by ACC; typically `active` for Report, `completed` for Decline).

### Changes in 0.2.0
- Status reason, variance reason and report delay reason codes aligned to FHIR Alignment Appendix 2; status reason value set renamed `acc-hti-procedure-status-reason`; `infrastructure-issue` added (not-done and stopped).
- Procedure accession number (identifier type ACSN), required when completed.
- Imaging technique moved from `Procedure.note` to a DiagnosticReport extension (1..1).
- HPI identifiers are mandatory for supplier, practitioners and facility; client DOB is mandatory.
- Service Variance Reason - Other extension removed; report delay reason no longer API-enforced.
