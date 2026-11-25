Profile: HtiReportBundle
Parent: Bundle
Id: acc-hti-report-bundle
Title: "ACC HTI Report Bundle"
Description: "Submitted when the supplier involvement in an HTI pathway has concluded: completed, stopped or not-done imaging services. Amendments and corrections re-use this bundle."
* insert Hti-Metadata
* identifier 0..1
* type = #collection (exactly)
* entry 1..*
* entry.fullUrl 1..1
* entry.resource 1..1
* entry.search 0..0
* entry.request 0..0
* entry.response 0..0
* entry ^slicing.discriminator.type = #profile
* entry ^slicing.discriminator.path = "resource"
* entry ^slicing.rules = #closed
* entry ^slicing.description = "Slice by resource profile"
* entry contains serviceRequest 1..1 and procedure 1..1 and diagnosticReport 0..1 and patient 1..1 and organization 1..1 and practitioner 1..* and location 1..1
* entry[serviceRequest].resource only HtiServiceRequestReport
* entry[procedure].resource only HtiProcedure
* entry[diagnosticReport].resource only HtiDiagnosticReport
* entry[patient].resource only HtiPatient
* entry[organization].resource only HtiOrganization
* entry[practitioner].resource only HtiPractitioner
* entry[location].resource only HtiLocation
* obeys hti-report-bundle-1 and hti-report-bundle-2

Profile: HtiReferralDeclineBundle
Parent: Bundle
Id: acc-hti-referral-decline-bundle
Title: "ACC HTI Referral Decline Bundle"
Description: "Submitted when the supplier declines an HTI referral; no service or report information is present."
* insert Hti-Metadata
* identifier 0..1
* type = #collection (exactly)
* entry 1..*
* entry.fullUrl 1..1
* entry.resource 1..1
* entry.search 0..0
* entry.request 0..0
* entry.response 0..0
* entry ^slicing.discriminator.type = #profile
* entry ^slicing.discriminator.path = "resource"
* entry ^slicing.rules = #closed
* entry ^slicing.description = "Slice by resource profile"
* entry contains serviceRequest 1..1 and patient 1..1 and organization 1..1 and practitioner 1..* and location 1..1
* entry[serviceRequest].resource only HtiServiceRequestDecline
* entry[patient].resource only HtiPatient
* entry[organization].resource only HtiOrganization
* entry[practitioner].resource only HtiPractitioner
* entry[location].resource only HtiLocation

Invariant: hti-report-bundle-1
Description: "A DiagnosticReport must be present unless Procedure.status is 'not-done', in which case it must be absent."
Expression: "entry.resource.ofType(Procedure).where(status = 'not-done').exists() = entry.resource.ofType(DiagnosticReport).empty()"
Severity: #error

Invariant: hti-report-bundle-2
Description: "A service variance reason is conditionally mandatory when the delivered procedure code differs from the requested procedure code."
Expression: "(entry.resource.ofType(Procedure).code.coding.where(system='http://snomed.info/sct').code = entry.resource.ofType(ServiceRequest).code.coding.where(system='http://snomed.info/sct').code) or entry.resource.ofType(Procedure).extension('http://hl7.org.nz/fhir/StructureDefinition/acc-hti-service-variance-reason').exists()"
Severity: #error
