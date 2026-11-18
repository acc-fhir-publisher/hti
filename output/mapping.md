# Business-to-FHIR Mapping - New Zealand ACC High Tech Imaging (HTI) Implementation Guide v0.4.0

* [**Table of Contents**](toc.md)
* **Business-to-FHIR Mapping**

## Business-to-FHIR Mapping

Mapping of HTI fields to FHIR elements, following **FHIR Alignment v0.3** Appendix 1. SC IDs from the background requirements workbook are shown for traceability only.

| | | | | |
| :--- | :--- | :--- | :--- | :--- |
| SC-001 | Service Type | - | - | Implied by bundle profile |
| SC-002 | ACC Claim Number | Y | Y | ServiceRequest.identifier[claimNumber] |
| SC-003 | Client DOB | Y | Y | Patient.birthDate (1..1) |
| SC-004 | Client NHI | Y | Y | Patient.identifier[NHI] (0..1) |
| SC-005 | Supplier ID | Y | Y | ServiceRequest.performer -> Organization.identifier[accVendorId] + [hpiOrganisationId] |
| SC-007 | Facility ID | Y | Y | ServiceRequest.locationReference -> Location.identifier[accFacilityId] + [hpiFacilityId] |
| SC-008 | Referral Received Date | Y | Y | ServiceRequest.extension[referralReceivedDate] |
| SC-009 | Referring Provider ID | Y | Y | ServiceRequest.requester -> Practitioner.identifier[accProviderId] + [hpiPersonId] |
| SC-012 | Requested Procedure | Y | Y | ServiceRequest.code (ACC HTI Procedure: SNOMED CT descendants of 363679005) |
| SC-013 | Description of Requested Service | Y | Y | ServiceRequest.note.text |
| SC-014 | Requested Side | - | - | n/a - procedure codes are site/laterality specific |
| SC-015 | First client contact attempt date | - | Y | ServiceRequest.extension[firstClientContactAttemptDate] |
| SC-016 | Referral Decision Date | Y | Y | ServiceRequest.extension[referralDecisionDate] |
| SC-017 | Referral Outcome | - | - | Implied by bundle profile |
| SC-018 | Decline Reason | - | Y | ServiceRequest.extension[declineReason] |
| SC-019 | Decline Reason - Other | - | - | Not carried (not in FHIR Alignment v0.3; see Open Issues) |
| SC-024 | Service Not Completed Reason | Y | - | Procedure.status + Procedure.statusReason |
| SC-025 | Service Not Completed - Other | - | - | Not carried (not in FHIR Alignment v0.3; see Open Issues) |
| SC-026 | Service Delivered Date | Y | - | Procedure.performedDateTime (planned date when not-done) |
| SC-027 | Delivered Procedure | Y | - | Procedure.code (ACC HTI Procedure: SNOMED CT descendants of 363679005) |
| SC-029 | Delivered Non-Core Service Description | Y | - | Procedure.extension[nonCoreServiceDescription] |
| SC-030 | Delivered Side | - | - | n/a - in procedure code |
| - | Accession Number | Y | - | Procedure.identifier[accessionNumber] (type ACSN) |
| SC-031 | Service Variance Reason | Y | - | Procedure.extension[serviceVarianceReason] |
| SC-035 | Service Delivered Provider ID | Y | - | Procedure.performer.actor -> Practitioner |
| SC-037 | Report Completed Date | Y | - | DiagnosticReport.issued |
| SC-038 | Report Received Date | - | - | System-derived by ACC API |
| SC-039 | Report Delay Reason | Y | - | DiagnosticReport.extension[reportDelayReason] |
| SC-040 | Report Provider ID | Y | - | DiagnosticReport.resultsInterpreter -> Practitioner |
| SC-042 | Imaging Technique | Y | - | DiagnosticReport.extension[imagingTechnique] |
| SC-043 | Adverse Event Type | Y | - | Procedure.extension[adverseEventType] (free text) |
| SC-044 | Report Comparison | Y | - | DiagnosticReport.extension[reportComparison] |
| SC-045 | Report Findings | Y | - | DiagnosticReport.extension[reportFindings] |
| SC-046 | Interpretation / Comment | Y | - | DiagnosticReport.conclusion |

Several SC IDs are reused for different fields in the workbook (e.g. SC-026), so the field name is the reliable key.

