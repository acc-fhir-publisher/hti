// Shared participants (inline, used inside example bundles)
Instance: hti-patient-1
InstanceOf: HtiPatient
Usage: #inline
* identifier[NHI].system = "https://standards.digital.health.nz/ns/nhi-id"
* identifier[NHI].value = "ZZZ0016"
* identifier[NHI].use = #official
* birthDate = "1980-05-12"

Instance: hti-supplier-1
InstanceOf: HtiOrganization
Usage: #inline
* identifier[accVendorId].value = "G12345"
* identifier[hpiOrganisationId].value = "G00001-G"
* name = "Example Imaging Ltd"

Instance: hti-facility-1
InstanceOf: HtiLocation
Usage: #inline
* identifier[accFacilityId].value = "F1234"
* identifier[hpiFacilityId].value = "F0K068-D"
* name = "Example Imaging - Wellington"

Instance: hti-referrer-1
InstanceOf: HtiPractitioner
Usage: #inline
* identifier[accProviderId].value = "J99966"
* identifier[hpiPersonId].value = "99ZZZZ"

Instance: hti-radiologist-1
InstanceOf: HtiPractitioner
Usage: #inline
* identifier[accProviderId].value = "R12345"

Instance: hti-report-provider-1
InstanceOf: HtiPractitioner
Usage: #inline
* identifier[accProviderId].value = "R67890"

RuleSet: HtiSR(status, decision)
* identifier[claimNumber].value = "AB12345"
* status = {status}
* intent = #order
* code = $SCT#113091000 "Magnetic resonance imaging"
* note.text = "MRI right knee - suspected meniscal tear following fall."
* subject = Reference(Patient/hti-patient-1)
* requester = Reference(Practitioner/hti-referrer-1)
* performer = Reference(Organization/hti-supplier-1)
* locationReference = Reference(Location/hti-facility-1)
* extension[referralReceivedDate].valueDate = "2026-09-01"
* extension[referralDecisionDate].valueDate = "{decision}"

RuleSet: HtiEntry(slice, type, id)
* entry[{slice}][+].fullUrl = "https://api.acc.co.nz/fhir/{type}/{id}"
* entry[{slice}][=].resource = {id}

RuleSet: HtiCommonEntries
* insert HtiEntry(patient, Patient, hti-patient-1)
* insert HtiEntry(organization, Organization, hti-supplier-1)
* insert HtiEntry(location, Location, hti-facility-1)
* insert HtiEntry(practitioner, Practitioner, hti-referrer-1)

// ---------- Exit: completed, with variance ----------
Instance: hti-sr-exit-1
InstanceOf: HtiServiceRequestExit
Usage: #inline
* insert HtiSR(#active, 2026-09-02)

Instance: hti-proc-completed-1
InstanceOf: HtiProcedure
Usage: #inline
* basedOn = Reference(ServiceRequest/hti-sr-exit-1)
* status = #completed
* code = $SCT#77477000 "Computerized axial tomography"
* subject = Reference(Patient/hti-patient-1)
* performedDateTime = "2026-09-10"
* performer[0].actor = Reference(Practitioner/hti-radiologist-1)
* note.text = "CT right knee, non-contrast, axial with sagittal/coronal reformats."
* extension[serviceVarianceReason].valueCodeableConcept = $hti-service-variance-reason-cs#clinical-appropriateness

Instance: hti-report-1
InstanceOf: HtiDiagnosticReport
Usage: #inline
* basedOn = Reference(ServiceRequest/hti-sr-exit-1)
* status = #final
* code = $hti-report-type-cs#hti-report
* subject = Reference(Patient/hti-patient-1)
* issued = "2026-09-11T09:30:00+12:00"
* resultsInterpreter = Reference(Practitioner/hti-report-provider-1)
* conclusion = "Findings consistent with a tear of the medial meniscus."
* extension[reportFindings].valueString = "Horizontal tear of the posterior horn of the medial meniscus. No fracture."
* extension[reportComparison].valueString = "No prior imaging available for comparison."

Instance: hti-exit-completed
InstanceOf: HtiExitBundle
Usage: #example
Description: "HTI Exit - procedure completed and reported, delivered procedure differs from requested (variance reason supplied)."
* type = #collection
* insert HtiEntry(serviceRequest, ServiceRequest, hti-sr-exit-1)
* insert HtiEntry(procedure, Procedure, hti-proc-completed-1)
* insert HtiEntry(diagnosticReport, DiagnosticReport, hti-report-1)
* insert HtiCommonEntries
* insert HtiEntry(practitioner, Practitioner, hti-radiologist-1)
* insert HtiEntry(practitioner, Practitioner, hti-report-provider-1)

// ---------- Exit: stopped (claustrophobia), report still produced ----------
Instance: hti-proc-stopped-1
InstanceOf: HtiProcedure
Usage: #inline
* basedOn = Reference(ServiceRequest/hti-sr-exit-1)
* status = #stopped
* statusReason = $hti-service-not-completed-reason-cs#claustrophobia
* code = $SCT#113091000 "Magnetic resonance imaging"
* subject = Reference(Patient/hti-patient-1)
* performedDateTime = "2026-09-10"
* performer[0].actor = Reference(Practitioner/hti-radiologist-1)
* note.text = "MRI right knee commenced; stopped after localiser sequences."

Instance: hti-exit-stopped
InstanceOf: HtiExitBundle
Usage: #example
Description: "HTI Exit - procedure stopped (claustrophobia); a report is still produced."
* type = #collection
* insert HtiEntry(serviceRequest, ServiceRequest, hti-sr-exit-1)
* insert HtiEntry(procedure, Procedure, hti-proc-stopped-1)
* insert HtiEntry(diagnosticReport, DiagnosticReport, hti-report-1)
* insert HtiCommonEntries
* insert HtiEntry(practitioner, Practitioner, hti-radiologist-1)
* insert HtiEntry(practitioner, Practitioner, hti-report-provider-1)

// ---------- Exit: not done (did not attend), no report ----------
Instance: hti-proc-not-done-1
InstanceOf: HtiProcedure
Usage: #inline
* basedOn = Reference(ServiceRequest/hti-sr-exit-1)
* status = #not-done
* statusReason = $hti-service-not-completed-reason-cs#did-not-attend
* code = $SCT#113091000 "Magnetic resonance imaging"
* subject = Reference(Patient/hti-patient-1)
* performedDateTime = "2026-09-10"

Instance: hti-exit-not-done
InstanceOf: HtiExitBundle
Usage: #example
Description: "HTI Exit - client did not attend; no DiagnosticReport."
* type = #collection
* insert HtiEntry(serviceRequest, ServiceRequest, hti-sr-exit-1)
* insert HtiEntry(procedure, Procedure, hti-proc-not-done-1)
* insert HtiCommonEntries

// ---------- Referral Decline ----------
Instance: hti-sr-decline-1
InstanceOf: HtiServiceRequestDecline
Usage: #inline
* insert HtiSR(#completed, 2026-09-05)
* extension[declineReason].valueCodeableConcept = $hti-referral-decline-reason-cs#client-not-contactable
* extension[firstClientContactAttemptDate].valueDate = "2026-09-02"

Instance: hti-referral-decline
InstanceOf: HtiReferralDeclineBundle
Usage: #example
Description: "HTI Referral Decline - client could not be contacted."
* type = #collection
* insert HtiEntry(serviceRequest, ServiceRequest, hti-sr-decline-1)
* insert HtiCommonEntries
