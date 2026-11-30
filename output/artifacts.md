# Artifacts Summary - New Zealand ACC High Tech Imaging (HTI) Implementation Guide v0.4.0

* [**Table of Contents**](toc.md)
* **Artifacts Summary**

## Artifacts Summary

This page provides a list of the FHIR artifacts defined as part of this implementation guide.

### Structures: Resource Profiles 

These define constraints on FHIR resources for systems conforming to this implementation guide.

| | |
| :--- | :--- |
| [ACC HTI DiagnosticReport](StructureDefinition-acc-hti-diagnosticreport.md) | Metadata and key content of the radiology report produced for the HTI procedure. The PDF report itself is out of scope. |
| [ACC HTI Facility](StructureDefinition-acc-hti-location.md) | The facility where the HTI procedure took place (or was to take place). ACC Facility ID and HPI Facility ID are both mandatory. |
| [ACC HTI Patient](StructureDefinition-acc-hti-patient.md) | The client receiving, or intended to receive, the HTI service. Provides NHI and/or date of birth for client and claim matching. |
| [ACC HTI Practitioner](StructureDefinition-acc-hti-practitioner.md) | A practitioner participating in the HTI pathway: referring provider, radiologist (service delivered provider) or report provider. ACC Provider ID and HPI CPN are both mandatory. |
| [ACC HTI Procedure](StructureDefinition-acc-hti-procedure.md) | The imaging procedure delivered, attempted (stopped) or planned but not done, as part of the HTI pathway. |
| [ACC HTI Referral Decline Bundle](StructureDefinition-acc-hti-referral-decline-bundle.md) | Submitted when the supplier declines an HTI referral; no service or report information is present. |
| [ACC HTI Report Bundle](StructureDefinition-acc-hti-report-bundle.md) | Submitted when the supplier involvement in an HTI pathway has concluded: completed, stopped or not-done imaging services. Amendments and corrections re-use this bundle. |
| [ACC HTI ServiceRequest (base)](StructureDefinition-acc-hti-servicerequest.md) | Common constraints for the HTI referral received by the supplier and the supplier’s interpretation of it. Specialised by the Report and Referral Decline profiles. |
| [ACC HTI ServiceRequest - Referral Decline](StructureDefinition-acc-hti-servicerequest-decline.md) | An HTI referral declined by the supplier, with the decline reason. |
| [ACC HTI ServiceRequest - Report](StructureDefinition-acc-hti-servicerequest-report.md) | The accepted HTI referral, as submitted in an HTI Report bundle. |
| [ACC HTI Supplier Organization](StructureDefinition-acc-hti-organization.md) | The contracted HTI supplier. ACC Vendor ID and HPI Organisation ID are both mandatory. |
| [HPI Location](StructureDefinition-HPILocation.md) | A physical location from which health goods and/or services are provided. They are also referred to as an HPI Facility. |
| [HPI Organization](StructureDefinition-HPIOrganization.md) | An entity that provides services of interest to, or is involved in, the business of health care service provision. |
| [HPI Practitioner](StructureDefinition-HPIPractitioner.md) | The practitioner exposed by the HPI. This is the person who delivers healthcare or healthcare related services. |
| [NHI Patient](StructureDefinition-NhiPatient.md) | The Patient resource exposed by the NHI. |

### Structures: Data Type Profiles 

These define constraints on FHIR data types for systems conforming to this implementation guide.

| | |
| :--- | :--- |
| [NHI Address](StructureDefinition-NhiAddress.md) | Adds additional, NHI specific extensions |

### Structures: Extension Definitions 

These define constraints on FHIR data types for systems conforming to this implementation guide.

| | |
| :--- | :--- |
| [Adverse Event Type](StructureDefinition-acc-hti-adverse-event-type.md) | Free-text description of a self-identified adverse event (FHIR Alignment v0.4.0 s4.2). |
| [BirthPlace](StructureDefinition-birth-place.md) | The country where the person was born |
| [Delivered Non-Core Service Description](StructureDefinition-acc-hti-non-core-service-description.md) | Description of a delivered non-core service (SC-029). |
| [Imaging Technique](StructureDefinition-acc-hti-imaging-technique.md) | The modality with a detailed description of what was undertaken (SC-042). Mandatory on every HTI DiagnosticReport. |
| [NameUseExtra](StructureDefinition-name-use-extra.md) | Additional name use codes for NHI names |
| [NhiAddressDerived](StructureDefinition-nhi-address-derived.md) | Address elements that are directly derived from the address validation service |
| [NotValidatedAddressReason](StructureDefinition-not-validated-address-reason.md) | The reason why the address has not been validated |
| [NzAddressId](StructureDefinition-nz-address-id.md) | Uniquely identifies this address as a physical entity. Will remain constant over time even if address administrative data such as DPID change |
| [OriginalText](StructureDefinition-gender-original-text.md) | The uncoded original text that was provided by the patient as their Gender |
| [Referral Decision Date](StructureDefinition-acc-hti-referral-decision-date.md) | Date the supplier made a decision on the referral (SC-016). |
| [Referral Decline Reason](StructureDefinition-acc-hti-referral-decline-reason.md) | Coded reason the supplier declined the referral (SC-018). |
| [Referral Received Date](StructureDefinition-acc-hti-referral-received-date.md) | Date the HTI supplier received the referral (SC-008). |
| [Report Comparison](StructureDefinition-acc-hti-report-comparison.md) | Comparison with previous imaging (SC-044). |
| [Report Delay Reason](StructureDefinition-acc-hti-report-delay-reason.md) | Coded reason the report was provided outside the agreed timeframe (SC-039). |
| [Report Findings](StructureDefinition-acc-hti-report-findings.md) | Body of the report describing what the radiologist observed (SC-045). |
| [Service Variance Reason](StructureDefinition-acc-hti-service-variance-reason.md) | Coded reason for a difference between the delivered and requested procedures (SC-031). Conditionally mandatory when the delivered procedure differs from the requested procedure. |

### Terminology: Value Sets 

These define sets of codes used by systems conforming to this implementation guide.

| | |
| :--- | :--- |
| [ACC HTI Procedure](ValueSet-acc-hti-procedure.md) | 
| | | |
| :--- | :--- | :--- |
| SNOMED CT procedure concepts allowed for HTI requested and delivered procedures: all descendants of 363679005 | Imaging (procedure) | (FHIR Alignment v0.4.0 Appendix 2). The latest New Zealand Edition of SNOMED CT is to be used; the edition is not pinned in this draft (see Open Issues). |
 |
| [HTI Not-Done Reason](ValueSet-acc-hti-not-done-reason.md) | Reasons allowed when Procedure.status = not-done. |
| [HTI Procedure Status](ValueSet-acc-hti-procedure-status.md) | Procedure.status values allowed for HTI (Service Completion Code). |
| [HTI Procedure Status Reason](ValueSet-acc-hti-procedure-status-reason.md) | All HTI procedure status reasons. Allowed codes per Procedure.status are constrained by invariants hti-proc-2 and hti-proc-3. |
| [HTI Referral Decline Reason](ValueSet-acc-hti-referral-decline-reason.md) | HTI referral decline reasons. |
| [HTI Report Delay Reason](ValueSet-acc-hti-report-delay-reason.md) | HTI report delay reasons. |
| [HTI Report Type](ValueSet-acc-hti-report-type.md) | Single-value value set for DiagnosticReport.code. |
| [HTI Service Variance Reason](ValueSet-acc-hti-service-variance-reason.md) | HTI service variance reasons. |
| [HTI Stopped Reason](ValueSet-acc-hti-stopped-reason.md) | Reasons allowed when Procedure.status = stopped. |

### Terminology: Code Systems 

These define new code systems used by systems conforming to this implementation guide.

| | |
| :--- | :--- |
| [HTI Procedure Status Reason](CodeSystem-acc-hti-procedure-status-reason.md) | Reasons an HTI imaging procedure was not done or was stopped (Procedure.statusReason). FHIR Alignment v0.4.0 Appendix 2. |
| [HTI Referral Decline Reason](CodeSystem-acc-hti-referral-decline-reason.md) | Coded reasons an HTI supplier declined a referral. |
| [HTI Report Delay Reason](CodeSystem-acc-hti-report-delay-reason.md) | Reasons a radiology report was provided outside the agreed timeframe. |
| [HTI Report Type](CodeSystem-acc-hti-report-type.md) | DiagnosticReport.code for HTI. |
| [HTI Service Variance Reason](CodeSystem-acc-hti-service-variance-reason.md) | Reasons the delivered procedure differs from the requested procedure. |

### Terminology: Naming Systems 

These define identifier and/or code system identities used by systems conforming to this implementation guide.

| | |
| :--- | :--- |
| [ACC Facility ID](NamingSystem-acc-facility-id.md) | ACC-assigned identifier for a supplier facility (location). |
| [ACC Provider ID](NamingSystem-acc-provider-id.md) | ACC-assigned identifier for a registered provider (practitioner). |
| [ACC Vendor ID](NamingSystem-acc-vendor-id.md) | ACC-assigned identifier for a contracted vendor (HTI supplier organisation). |

### Example: Example Instances 

These are example instances that show what data produced and consumed by systems conforming with this implementation guide might look like.

| | |
| :--- | :--- |
| [hti-referral-decline](Bundle-hti-referral-decline.md) | HTI Referral Decline - client could not be contacted. |
| [hti-report-completed](Bundle-hti-report-completed.md) | HTI Report - procedure completed and reported; MRI requested, CT delivered (variance reason supplied); accession number present. |
| [hti-report-not-done](Bundle-hti-report-not-done.md) | HTI Report - client did not attend; no DiagnosticReport. |
| [hti-report-stopped](Bundle-hti-report-stopped.md) | HTI Report - procedure stopped (claustrophobia); a report is still produced. |

