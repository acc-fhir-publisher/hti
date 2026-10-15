# Artifacts Summary - New Zealand ACC High Tech Imaging (HTI) Implementation Guide v0.1.0

* [**Table of Contents**](toc.md)
* **Artifacts Summary**

## Artifacts Summary

This page provides a list of the FHIR artifacts defined as part of this implementation guide.

### Structures: Resource Profiles 

These define constraints on FHIR resources for systems conforming to this implementation guide.

| | |
| :--- | :--- |
| [ACC HTI DiagnosticReport](StructureDefinition-acc-hti-diagnosticreport.md) | Metadata and key content of the radiology report produced for the HTI procedure. The PDF report itself is out of scope. |
| [ACC HTI Exit Bundle](StructureDefinition-acc-hti-exit-bundle.md) | Submitted when the supplier involvement in an HTI pathway has concluded: completed, stopped or not-done imaging services. Amendments and corrections re-use this bundle. |
| [ACC HTI Facility](StructureDefinition-acc-hti-location.md) | The facility where the HTI procedure took place (or was to take place). ACC Facility ID is mandatory; HPI Facility ID is optional. |
| [ACC HTI Patient](StructureDefinition-acc-hti-patient.md) | The client receiving, or intended to receive, the HTI service. Provides NHI and/or date of birth for client and claim matching. |
| [ACC HTI Practitioner](StructureDefinition-acc-hti-practitioner.md) | A practitioner participating in the HTI pathway: referring provider, radiologist (service delivered provider) or report provider. ACC Provider ID is mandatory; HPI CPN is optional. |
| [ACC HTI Procedure](StructureDefinition-acc-hti-procedure.md) | The imaging procedure delivered, attempted (stopped) or planned but not done, as part of the HTI pathway. |
| [ACC HTI Referral Decline Bundle](StructureDefinition-acc-hti-referral-decline-bundle.md) | Submitted when the supplier declines an HTI referral; no service or report information is present. |
| [ACC HTI ServiceRequest (base)](StructureDefinition-acc-hti-servicerequest.md) | Common constraints for the HTI referral received by the supplier and the supplier’s interpretation of it. Specialised by the Exit and Referral Decline profiles. |
| [ACC HTI ServiceRequest - Exit](StructureDefinition-acc-hti-servicerequest-exit.md) | The accepted HTI referral, as submitted in an HTI Exit bundle. |
| [ACC HTI ServiceRequest - Referral Decline](StructureDefinition-acc-hti-servicerequest-decline.md) | An HTI referral declined by the supplier, with the decline reason. |
| [ACC HTI Supplier Organization](StructureDefinition-acc-hti-organization.md) | The contracted HTI supplier. ACC Vendor ID is mandatory; HPI Organisation ID is optional. |

### Structures: Extension Definitions 

These define constraints on FHIR data types for systems conforming to this implementation guide.

| | |
| :--- | :--- |
| [Adverse Event Type](StructureDefinition-acc-hti-adverse-event-type.md) | Free-text description of a self-identified adverse event (SC-043). |
| [Delivered Non-Core Service Description](StructureDefinition-acc-hti-non-core-service-description.md) | Description of a delivered non-core service (SC-029). |
| [First Client Contact Attempt Date](StructureDefinition-acc-hti-first-client-contact-attempt-date.md) | Date the supplier first attempted to contact the client (SC-015). Required when the decline reason is client-not-contactable. |
| [Referral Decision Date](StructureDefinition-acc-hti-referral-decision-date.md) | Date the supplier made a decision on the referral (SC-016). |
| [Referral Decline Reason](StructureDefinition-acc-hti-referral-decline-reason.md) | Coded reason the supplier declined the referral (SC-018). |
| [Referral Decline Reason - Other](StructureDefinition-acc-hti-referral-decline-reason-other.md) | Free-text decline reason when the coded reason is other (SC-019). |
| [Referral Received Date](StructureDefinition-acc-hti-referral-received-date.md) | Date the HTI supplier received the referral (SC-008). |
| [Report Comparison](StructureDefinition-acc-hti-report-comparison.md) | Comparison with previous imaging (SC-044). |
| [Report Delay Reason](StructureDefinition-acc-hti-report-delay-reason.md) | Coded reason the report was provided outside the agreed timeframe (SC-039). |
| [Report Findings](StructureDefinition-acc-hti-report-findings.md) | Body of the report describing what the radiologist observed (SC-045). |
| [Service Not Completed Reason - Other](StructureDefinition-acc-hti-service-not-completed-other-reason.md) | Free-text reason when Procedure.statusReason is other (SC-025). |
| [Service Variance Reason](StructureDefinition-acc-hti-service-variance-reason.md) | Coded reason the delivered procedure differs from the requested procedure (SC-031). |
| [Service Variance Reason - Other](StructureDefinition-acc-hti-service-variance-reason-other.md) | Free-text variance reason when the coded variance reason is other. |

### Terminology: Value Sets 

These define sets of codes used by systems conforming to this implementation guide.

| | |
| :--- | :--- |
| [ACC HTI Procedure](ValueSet-acc-hti-procedure.md) | 
| | | |
| :--- | :--- | :--- |
| DRAFT placeholder for the constrained ACC HTI Procedure value set (SNOMED CT). Until ACC publishes the enumerated set, any SNOMED CT descendant of 363679005 | Imaging (procedure) | is allowed. Concepts carry modality, body site, laterality, multi-region and contrast. ACC service item codes (e.g. R11A, T30) are NOT used here. |
 |
| [HTI Not-Done Reason](ValueSet-acc-hti-not-done-reason.md) | Reasons allowed when Procedure.status = not-done. |
| [HTI Procedure Status](ValueSet-acc-hti-procedure-status.md) | Procedure.status values allowed for HTI (Service Completion Code). |
| [HTI Referral Decline Reason](ValueSet-acc-hti-referral-decline-reason.md) | HTI referral decline reasons. |
| [HTI Report Delay Reason](ValueSet-acc-hti-report-delay-reason.md) | HTI report delay reasons. |
| [HTI Report Type](ValueSet-acc-hti-report-type.md) | Single-value value set for DiagnosticReport.code. |
| [HTI Service Not Completed Reason](ValueSet-acc-hti-service-not-completed-reason.md) | All HTI service not completed reasons. |
| [HTI Service Variance Reason](ValueSet-acc-hti-service-variance-reason.md) | HTI service variance reasons. |
| [HTI Stopped Reason](ValueSet-acc-hti-stopped-reason.md) | Reasons allowed when Procedure.status = stopped. |

### Terminology: Code Systems 

These define new code systems used by systems conforming to this implementation guide.

| | |
| :--- | :--- |
| [HTI Referral Decline Reason](CodeSystem-acc-hti-referral-decline-reason.md) | Coded reasons an HTI supplier declined a referral. |
| [HTI Report Delay Reason](CodeSystem-acc-hti-report-delay-reason.md) | Reasons a radiology report was provided outside the agreed timeframe. |
| [HTI Report Type](CodeSystem-acc-hti-report-type.md) | DiagnosticReport.code for HTI. |
| [HTI Service Not Completed Reason](CodeSystem-acc-hti-service-not-completed-reason.md) | Reasons an HTI imaging procedure was not done or was stopped (Procedure.statusReason). |
| [HTI Service Variance Reason](CodeSystem-acc-hti-service-variance-reason.md) | Reasons the delivered procedure differs from the requested procedure. |

### Example: Example Instances 

These are example instances that show what data produced and consumed by systems conforming with this implementation guide might look like.

| | |
| :--- | :--- |
| [hti-exit-completed](Bundle-hti-exit-completed.md) | HTI Exit - procedure completed and reported, delivered procedure differs from requested (variance reason supplied). |
| [hti-exit-not-done](Bundle-hti-exit-not-done.md) | HTI Exit - client did not attend; no DiagnosticReport. |
| [hti-exit-stopped](Bundle-hti-exit-stopped.md) | HTI Exit - procedure stopped (claustrophobia); a report is still produced. |
| [hti-referral-decline](Bundle-hti-referral-decline.md) | HTI Referral Decline - client could not be contacted. |

