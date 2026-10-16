This Implementation Guide defines the HL7 FHIR R4 representation of **High Tech Imaging (HTI)** submissions from contracted suppliers to ACC.

It implements *SC - High Tech Imaging - FHIR Alignment* (v0.1, draft) and the coded sets in *SC HTI Data points DRAFT v141026*.

> **Status: DRAFT.** Several design points are still open - see [Open Issues](open-issues.html).

### Scope
- HTI Exit and HTI Referral Decline submission bundles
- Resource profiles, extensions, value sets and validation rules
- NZ base (NzPatient/NzPractitioner/NzOrganization/NzLocation) with NHI/HPI identifiers, plus mandatory ACC identifiers

### Out of scope
API design, authentication/authorisation, EOS persistence, downstream reporting and document (PDF) management.

### Core resources

| Resource | HTI usage |
|---|---|
| [ServiceRequest](StructureDefinition-acc-hti-servicerequest.html) | Referral received and requested imaging procedure |
| [Procedure](StructureDefinition-acc-hti-procedure.html) | Imaging procedure delivered, stopped or not done |
| [DiagnosticReport](StructureDefinition-acc-hti-diagnosticreport.html) | Radiology report metadata/content |
| [Patient](StructureDefinition-acc-hti-patient.html) | Client (NHI and/or DOB) |
| [Organization](StructureDefinition-acc-hti-organization.html) | HTI supplier |
| [Practitioner](StructureDefinition-acc-hti-practitioner.html) | Referrer, radiologist, report provider |
| [Location](StructureDefinition-acc-hti-location.html) | Facility |
