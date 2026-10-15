Profile: HtiServiceRequest
Parent: ServiceRequest
Id: acc-hti-servicerequest
Title: "ACC HTI ServiceRequest (base)"
Description: "Common constraints for the HTI referral received by the supplier and the supplier's interpretation of it. Specialised by the Exit and Referral Decline profiles."
* insert Hti-Metadata
* identifier 1..*
* identifier ^slicing.discriminator.type = #value
* identifier ^slicing.discriminator.path = "system"
* identifier ^slicing.rules = #open
* identifier contains claimNumber 1..1
* identifier[claimNumber].system = $acc-claim-number (exactly)
* identifier[claimNumber].value 1..1
* identifier[claimNumber] ^short = "ACC45 claim number (SC-002)"
* intent = #order (exactly)
* code 1..1
* code from $hti-procedure-vs (required)
* code ^short = "Requested procedure (SNOMED CT) (SC-012)"
* note 1..1
* note.text ^short = "Description of requested service / indications (SC-013)"
* subject only Reference(HtiPatient)
* requester 1..1
* requester only Reference(HtiPractitioner)
* requester ^short = "Referring provider (SC-009)"
* performer 1..1
* performer only Reference(HtiOrganization)
* performer ^short = "HTI supplier (SC-005)"
* locationReference 1..1
* locationReference only Reference(HtiLocation)
* locationReference ^short = "Facility (SC-007)"
* extension contains
    $hti-referral-received-date named referralReceivedDate 1..1 and
    $hti-referral-decision-date named referralDecisionDate 1..1
* obeys hti-sr-1

Invariant: hti-sr-1
Description: "Referral decision date must not be before referral received date."
Expression: "extension('http://hl7.org.nz/fhir/StructureDefinition/acc-hti-referral-decision-date').value >= extension('http://hl7.org.nz/fhir/StructureDefinition/acc-hti-referral-received-date').value"
Severity: #error

Profile: HtiServiceRequestExit
Parent: HtiServiceRequest
Id: acc-hti-servicerequest-exit
Title: "ACC HTI ServiceRequest - Exit"
Description: "The accepted HTI referral, as submitted in an HTI Exit bundle."
* insert Hti-Metadata
* status = #active (exactly)

Profile: HtiServiceRequestDecline
Parent: HtiServiceRequest
Id: acc-hti-servicerequest-decline
Title: "ACC HTI ServiceRequest - Referral Decline"
Description: "An HTI referral declined by the supplier, with the decline reason."
* insert Hti-Metadata
* status = #completed (exactly)
* extension contains
    $hti-referral-decline-reason named declineReason 1..1 and
    $hti-referral-decline-reason-other named declineReasonOther 0..1 and
    $hti-first-client-contact-attempt-date named firstClientContactAttemptDate 0..1
* obeys hti-srd-1 and hti-srd-2

Invariant: hti-srd-1
Description: "Decline Reason - Other must be supplied if, and only if, the decline reason is 'other'."
Expression: "extension('http://hl7.org.nz/fhir/StructureDefinition/acc-hti-referral-decline-reason').value.coding.where(code='other').exists() = extension('http://hl7.org.nz/fhir/StructureDefinition/acc-hti-referral-decline-reason-other').exists()"
Severity: #error

Invariant: hti-srd-2
Description: "First client contact attempt date is required when the decline reason is 'client-not-contactable'."
Expression: "extension('http://hl7.org.nz/fhir/StructureDefinition/acc-hti-referral-decline-reason').value.coding.where(code='client-not-contactable').exists() implies extension('http://hl7.org.nz/fhir/StructureDefinition/acc-hti-first-client-contact-attempt-date').exists()"
Severity: #error
