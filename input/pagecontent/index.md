### Introduction

The New Zealand ACC High Tech Imaging (HTI) Implementation Guide defines how contracted imaging suppliers can submit structured information about HTI services to the Accident Compensation Corporation (ACC) using HL7 FHIR R4.

The guide provides the technical specifications, FHIR profiles, terminology, business rules and implementation guidance needed to support consistent information exchange between supplier systems and ACC.

The guide describes the process changes that will replace how imaging reports are currently sent to ACC.

It is intended for imaging suppliers, software vendors, system integrators and technical teams responsible for implementing HTI information submissions.

### About High Tech Imaging

ACC funds High Tech Imaging services to support the assessment, diagnosis and treatment of injuries.

These services include advanced diagnostic imaging provided by contracted suppliers following referral from an appropriate health practitioner.

The HTI information exchange enables ACC to receive structured information about:

- Referrals received by imaging suppliers.
- Imaging services delivered, attempted or not completed.
- Referrals declined before service delivery.
- Radiology reports and associated reporting information.

This information supports ACC's operational processes, contract management, service performance monitoring and analysis.

### Purpose of this Implementation Guide

This guide establishes a consistent FHIR-based approach for exchanging HTI information between contracted suppliers and ACC.

It defines:

- The supported HTI submission types.
- FHIR resources and profiles used to represent HTI information.
- Required identifiers and terminology.
- Business rules and validation requirements.
- Relationships between resources.
- Submission structures and implementation requirements.

The guide supports consistent interpretation and implementation across different supplier systems.

### HTI Information Exchange

The HTI information exchange supports two submission types.

#### HTI Report

Submitted when the supplier's involvement in an HTI pathway has concluded.

This includes imaging services that:

- Were completed and reported.
- Commenced but could not be completed.
- Were arranged but ultimately not delivered.

Where applicable, the submission includes referral information, procedure outcomes and associated radiology reporting information.

The API supports creating reports (`POST`) and updating or correcting submitted reports (`PUT`). The Submission ID that ACC returns in the response body of the create request is the key for any subsequent update. See [API & Capability Statement](api.html).

#### HTI Referral Decline

Submitted when a supplier declines a referral before imaging services are delivered.

This submission contains the relevant referral, participant and decline information. It does not include a Procedure or DiagnosticReport.

### FHIR Resource Model

The HTI information model uses three primary clinical FHIR resources:

| Resource | Purpose |
|---|---|
| [ServiceRequest](StructureDefinition-acc-hti-servicerequest.html) | Represents the imaging referral and requested service. |
| [Procedure](StructureDefinition-acc-hti-procedure.html) | Represents the imaging procedure delivered, attempted or not completed. |
| [DiagnosticReport](StructureDefinition-acc-hti-diagnosticreport.html) | Represents the associated radiology report and reporting information. |

Supporting resources identify the client, supplier, practitioners and imaging facility.

These include Patient, Organization, Practitioner and Location.

The resources are grouped into FHIR Bundles according to the relevant HTI submission type.

### How to Read This Guide

The guide is organised into sections accessible through the navigation bar.

| Section | Description |
|---|---|
| Submission Types | Describes the supported HTI submissions and their FHIR Bundle structures. |
| Profiles | Defines the FHIR profiles and constraints applicable to HTI information. |
| Business Mapping | Mapping of HTI business attributes to FHIR resources and elements. |
| Business Rules | Describes validation requirements and rules governing submissions. |
| Terminology | Lists the ValueSets, CodeSystems and coded information used in HTI submissions. |
| Identifiers | Defines the identifiers used for clients, suppliers, practitioners, facilities and ACC records. |
| API | Describes the supported API interactions (create and update) and the CapabilityStatement. |
| Table of Contents | Provides a structured list of the guide's contents. |
| Artifact Index | Lists the FHIR artefacts defined within the guide. |
