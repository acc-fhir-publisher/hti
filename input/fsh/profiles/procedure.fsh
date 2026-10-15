Profile: HtiProcedure
Parent: Procedure
Id: acc-hti-procedure
Title: "ACC HTI Procedure"
Description: "The imaging procedure delivered, attempted (stopped) or planned but not done, as part of the HTI pathway."
* insert Hti-Metadata
* basedOn 1..1
* basedOn only Reference(HtiServiceRequestExit)
* status from $hti-procedure-status-vs (required)
* status ^short = "completed | stopped | not-done (Service Completion Code, SC-024)"
* statusReason from $hti-service-not-completed-reason-vs (required)
* statusReason.coding 1..1
* statusReason ^short = "Service not completed reason (SC-024); see hti-proc-1..3"
* code 1..1
* code from $hti-procedure-vs (required)
* code ^short = "Delivered (or planned) procedure (SNOMED CT) (SC-027)"
* subject only Reference(HtiPatient)
* performed[x] 1..1
* performed[x] only dateTime
* performed[x] ^short = "Service delivered date (SC-026)"
* performer.actor only Reference(HtiPractitioner)
* performer.actor ^short = "Service delivered provider / radiologist (SC-035)"
* note 0..1
* note.text ^short = "Imaging technique (SC-042)"
* extension contains
    $hti-service-not-completed-other-reason named serviceNotCompletedOtherReason 0..1 and
    $hti-non-core-service-description named nonCoreServiceDescription 0..1 and
    $hti-adverse-event-type named adverseEventType 0..1 and
    $hti-service-variance-reason named serviceVarianceReason 0..1 and
    $hti-service-variance-reason-other named serviceVarianceReasonOther 0..1
* obeys hti-proc-1 and hti-proc-2 and hti-proc-3 and hti-proc-4 and hti-proc-5 and hti-proc-6

Invariant: hti-proc-1
Description: "statusReason must be absent when status is 'completed' and present otherwise."
Expression: "(status = 'completed') = statusReason.empty()"
Severity: #error

Invariant: hti-proc-2
Description: "When status is 'not-done', statusReason must be one of: did-not-attend, client-cancelled, supplier-cancelled, unable-to-contact-client, service-no-longer-required, other."
Expression: "status = 'not-done' implies statusReason.coding.where(system='http://hl7.org.nz/fhir/CodeSystem/acc-hti-service-not-completed-reason' and code in ('did-not-attend' | 'client-cancelled' | 'supplier-cancelled' | 'unable-to-contact-client' | 'service-no-longer-required' | 'other')).exists()"
Severity: #error

Invariant: hti-proc-3
Description: "When status is 'stopped', statusReason must be one of: contraindication, claustrophobia, other."
Expression: "status = 'stopped' implies statusReason.coding.where(system='http://hl7.org.nz/fhir/CodeSystem/acc-hti-service-not-completed-reason' and code in ('contraindication' | 'claustrophobia' | 'other')).exists()"
Severity: #error

Invariant: hti-proc-4
Description: "Service Not Completed Reason - Other must be supplied if, and only if, statusReason is 'other'."
Expression: "statusReason.coding.where(code='other').exists() = extension('http://hl7.org.nz/fhir/StructureDefinition/acc-hti-service-not-completed-other-reason').exists()"
Severity: #error

Invariant: hti-proc-5
Description: "Service Variance Reason - Other must be supplied if, and only if, the service variance reason is 'other'."
Expression: "extension('http://hl7.org.nz/fhir/StructureDefinition/acc-hti-service-variance-reason').value.coding.where(code='other').exists() = extension('http://hl7.org.nz/fhir/StructureDefinition/acc-hti-service-variance-reason-other').exists()"
Severity: #error

Invariant: hti-proc-6
Description: "Imaging technique (note) and the radiologist (performer) are required unless status is 'not-done'."
Expression: "status != 'not-done' implies (note.text.exists() and performer.actor.exists())"
Severity: #error
