Profile: HtiProcedure
Parent: Procedure
Id: acc-hti-procedure
Title: "ACC HTI Procedure"
Description: "The imaging procedure delivered, attempted (stopped) or planned but not done, as part of the HTI pathway."
* insert Hti-Metadata
* basedOn 1..1
* basedOn only Reference(HtiServiceRequestExit)
* identifier ^slicing.discriminator.type = #pattern
* identifier ^slicing.discriminator.path = "type"
* identifier ^slicing.rules = #open
* identifier ^slicing.description = "Slice by identifier type"
* identifier contains accessionNumber 0..1
* identifier[accessionNumber].type = $v2-0203#ACSN
* identifier[accessionNumber].value 1..1
* identifier[accessionNumber] ^short = "Accession number (PACS image reference); required when status = completed (hti-proc-7)"
* status from $hti-procedure-status-vs (required)
* status ^short = "completed | stopped | not-done (Service Completion Code, SC-024)"
* statusReason from $hti-procedure-status-reason-vs (required)
* statusReason.coding 1..1
* statusReason ^short = "Procedure status reason (SC-024); see hti-proc-1..3"
* code 1..1
* code from $hti-procedure-vs (required)
* code ^short = "Delivered (or planned) procedure (SNOMED CT) (SC-027)"
* subject only Reference(HtiPatient)
* performed[x] 1..1
* performed[x] only dateTime
* performed[x] ^short = "Service delivered date (planned date when not-done) (SC-026)"
* performer.actor only Reference(HtiPractitioner)
* performer.actor ^short = "Service delivered provider / radiologist (SC-035)"
* note 0..0
* note ^comment = "Imaging technique is carried on the DiagnosticReport (acc-hti-imaging-technique extension)."
* extension contains
    $hti-service-not-completed-other-reason named serviceNotCompletedOtherReason 0..1 and
    $hti-non-core-service-description named nonCoreServiceDescription 0..1 and
    $hti-adverse-event-type named adverseEventType 0..1 and
    $hti-service-variance-reason named serviceVarianceReason 0..1
* obeys hti-proc-1 and hti-proc-2 and hti-proc-3 and hti-proc-4 and hti-proc-6 and hti-proc-7

Invariant: hti-proc-1
Description: "statusReason must be absent when status is 'completed' and present otherwise."
Expression: "(status = 'completed') = statusReason.empty()"
Severity: #error

Invariant: hti-proc-2
Description: "When status is 'not-done', statusReason must be one of: client-did-not-attend, client-cancelled, supplier-cancelled, unable-to-contact-client, service-no-longer-required, infrastructure-issue, other."
Expression: "status = 'not-done' implies statusReason.coding.where(system='http://hl7.org.nz/fhir/CodeSystem/acc-hti-procedure-status-reason' and code in ('client-did-not-attend' | 'client-cancelled' | 'supplier-cancelled' | 'unable-to-contact-client' | 'service-no-longer-required' | 'infrastructure-issue' | 'other')).exists()"
Severity: #error

Invariant: hti-proc-3
Description: "When status is 'stopped', statusReason must be one of: contraindication, claustrophobia, infrastructure-issue, other."
Expression: "status = 'stopped' implies statusReason.coding.where(system='http://hl7.org.nz/fhir/CodeSystem/acc-hti-procedure-status-reason' and code in ('contraindication' | 'claustrophobia' | 'infrastructure-issue' | 'other')).exists()"
Severity: #error

Invariant: hti-proc-4
Description: "Service Not Completed Reason - Other must be supplied if, and only if, statusReason is 'other'."
Expression: "statusReason.coding.where(code='other').exists() = extension('http://hl7.org.nz/fhir/StructureDefinition/acc-hti-service-not-completed-other-reason').exists()"
Severity: #error

Invariant: hti-proc-6
Description: "The radiologist (performer) is required unless status is 'not-done'."
Expression: "status != 'not-done' implies performer.actor.exists()"
Severity: #error

Invariant: hti-proc-7
Description: "An accession number (identifier type ACSN) is required when status is 'completed'."
Expression: "status = 'completed' implies identifier.where(type.coding.where(system='http://terminology.hl7.org/CodeSystem/v2-0203' and code='ACSN').exists() and value.exists()).exists()"
Severity: #error
