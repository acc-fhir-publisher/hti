Instance: acc-hti-server
InstanceOf: CapabilityStatement
Usage: #definition
Title: "ACC HTI Submission API"
Description: "Capabilities of the ACC HTI Submission API. Suppliers create HTI Report and HTI Referral Decline submissions with POST; ACC assigns and returns a Submission ID. HTI Report submissions are updated or corrected with PUT, using the Submission ID as the key."
* url = "http://hl7.org.nz/fhir/CapabilityStatement/acc-hti-server"
* version = "0.4.0"
* name = "AccHtiServer"
* title = "ACC HTI Submission API"
* status = #draft
* experimental = true
* date = "2026-12-15"
* publisher = "ACC New Zealand"
* contact[0].telecom[0].system = #email
* contact[0].telecom[0].value = "integrationsupport@acc.co.nz"
* contact[0].telecom[0].use = #work
* jurisdiction = urn:iso:std:iso:3166-1-2#NZ "New Zealand"
* copyright = "ACC New Zealand 2026+; Licensed Under Creative Commons No Rights Reserved."
* kind = #requirements
* fhirVersion = #4.0.1
* format[0] = #json
* rest[0].mode = #server
* rest[0].documentation = """
The ACC HTI Submission API receives HTI submissions from contracted imaging suppliers as FHIR `collection` Bundles.

- **Create** (`POST [base]/Bundle`) is supported for both the HTI Report and HTI Referral Decline bundles. ACC validates the bundle, generates a Submission ID and returns it in the response body as `Bundle.id` (also in the `Location` header).
- **Update** (`PUT [base]/Bundle/[submissionId]`) is supported for HTI Report bundles only, to amend or correct a previously accepted report. The Submission ID returned by the create is the key; `Bundle.id` in the body must match it.
- Validation failures are returned as an `OperationOutcome`.

Authentication and authorisation are outside the scope of this guide.
"""
* rest[0].resource[0].type = #Bundle
* rest[0].resource[0].supportedProfile[0] = Canonical(HtiReportBundle)
* rest[0].resource[0].supportedProfile[+] = Canonical(HtiReferralDeclineBundle)
* rest[0].resource[0].documentation = "HTI submissions. The Submission ID is the ACC-assigned logical id of the submitted Bundle. Update applies to HTI Report submissions only; HTI Referral Decline submissions cannot be updated."
* rest[0].resource[0].interaction[0].code = #create
* rest[0].resource[0].interaction[0].documentation = "POST [base]/Bundle with an HTI Report or HTI Referral Decline bundle. Any Bundle.id supplied is ignored. On success ACC returns 201 Created with the stored Bundle in the response body; Bundle.id carries the ACC-generated Submission ID, which is also in the Location header. Invalid submissions return 400/422 with an OperationOutcome."
* rest[0].resource[0].interaction[+].code = #update
* rest[0].resource[0].interaction[=].documentation = "PUT [base]/Bundle/[submissionId] with a complete replacement HTI Report bundle, to amend or correct a previously accepted HTI Report. The Submission ID is the primary key and Bundle.id must equal it. Returns 200 OK with the updated Bundle. Unknown Submission IDs return 404; a Submission ID for an HTI Referral Decline, or a non-HTI-Report bundle, is rejected with an OperationOutcome. Update cannot be used to create a submission."
* rest[0].resource[0].versioning = #versioned
* rest[0].resource[0].readHistory = false
* rest[0].resource[0].updateCreate = false
* rest[0].resource[0].conditionalCreate = false
* rest[0].resource[0].conditionalUpdate = false
* rest[0].resource[0].conditionalDelete = #not-supported
