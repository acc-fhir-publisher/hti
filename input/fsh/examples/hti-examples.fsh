// Shared participants (inline, used inside example bundles)
Instance: hti-patient-1
InstanceOf: HtiPatient
Usage: #inline
* identifier[NHI].system = "https://standards.digital.health.nz/ns/nhi-id"
* identifier[NHI].value = "ZZZ0016"
* identifier[NHI].use = #official
* birthDate = "1980-05-12"
* name.extension[preferred].valueBoolean = true
* name.family = "Example"
* name.given = "Alex"

Instance: hti-supplier-1
InstanceOf: HtiOrganization
Usage: #inline
* identifier[accVendorId].value = "G12345"
* identifier[accVendorId].use = #official
* identifier[orgId].value = "G00001-G"
* identifier[orgId].use = #official
* name = "Example Imaging Ltd"

Instance: hti-facility-1
InstanceOf: HtiLocation
Usage: #inline
* identifier[accFacilityId].value = "F1234"
* identifier[accFacilityId].use = #official
* identifier[facId].value = "F0K068-D"
* identifier[facId].use = #official
* name = "Example Imaging - Wellington"

Instance: hti-referrer-1
InstanceOf: HtiPractitioner
Usage: #inline
* identifier[accProviderId].value = "J99966"
* identifier[accProviderId].use = #official
* identifier[HPI].value = "99ZZZZ"
* identifier[HPI].use = #official

Instance: hti-radiologist-1
InstanceOf: HtiPractitioner
Usage: #inline
* identifier[accProviderId].value = "R12345"
* identifier[accProviderId].use = #official
* identifier[HPI].value = "99ZZRA"
* identifier[HPI].use = #official

Instance: hti-report-provider-1
InstanceOf: HtiPractitioner
Usage: #inline
* identifier[accProviderId].value = "R67890"
* identifier[accProviderId].use = #official
* identifier[HPI].value = "99ZZRB"
* identifier[HPI].use = #official

RuleSet: HtiSR(status, decision)
* identifier[claimNumber].value = "AB12345"
* status = {status}
* intent = #order
* code = $SCT#41333006 "MRI of lumbar spine with contrast"
* note.text = "MRI lumbar spine with contrast - suspected disc herniation following lifting injury."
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

// ---------- Report: completed, with variance ----------
Instance: hti-sr-report-1
InstanceOf: HtiServiceRequestReport
Usage: #inline
* insert HtiSR(#active, 2026-09-02)

Instance: hti-proc-completed-1
InstanceOf: HtiProcedure
Usage: #inline
* basedOn = Reference(ServiceRequest/hti-sr-report-1)
* identifier[accessionNumber].value = "ACC-EXIM-20260910-0042"
* status = #completed
* code = $SCT#90523008 "CT of lumbar spine with contrast"
* subject = Reference(Patient/hti-patient-1)
* performedDateTime = "2026-09-10"
* performer[0].actor = Reference(Practitioner/hti-radiologist-1)
* extension[serviceVarianceReason].valueCodeableConcept = $hti-service-variance-reason-cs#appropriateness

Instance: hti-report-1
InstanceOf: HtiDiagnosticReport
Usage: #inline
* basedOn = Reference(ServiceRequest/hti-sr-report-1)
* status = #final
* code = $hti-report-type-cs#hti-report
* subject = Reference(Patient/hti-patient-1)
* issued = "2026-09-11T09:30:00+12:00"
* resultsInterpreter = Reference(Practitioner/hti-report-provider-1)
* conclusion = "L4/5 posterior disc protrusion contacting the descending left L5 nerve root."
* extension[imagingTechnique].valueString = "CT lumbar spine with IV contrast; axial acquisition with sagittal and coronal reformats."
* extension[reportFindings].valueString = "Posterior disc protrusion at L4/5 contacting the descending left L5 nerve root. No fracture. Vertebral body heights maintained."
* extension[reportComparison].valueString = "No prior imaging available for comparison."

Instance: hti-report-completed
InstanceOf: HtiReportBundle
Usage: #example
Description: "HTI Report - procedure completed and reported; MRI requested, CT delivered (variance reason supplied); accession number present."
* type = #collection
* insert HtiEntry(serviceRequest, ServiceRequest, hti-sr-report-1)
* insert HtiEntry(procedure, Procedure, hti-proc-completed-1)
* insert HtiEntry(diagnosticReport, DiagnosticReport, hti-report-1)
* insert HtiCommonEntries
* insert HtiEntry(practitioner, Practitioner, hti-radiologist-1)
* insert HtiEntry(practitioner, Practitioner, hti-report-provider-1)

// ---------- Report: stopped (claustrophobia), report still produced ----------
Instance: hti-proc-stopped-1
InstanceOf: HtiProcedure
Usage: #inline
* basedOn = Reference(ServiceRequest/hti-sr-report-1)
* status = #stopped
* statusReason = $hti-procedure-status-reason-cs#claustrophobia
* code = $SCT#41333006 "MRI of lumbar spine with contrast"
* subject = Reference(Patient/hti-patient-1)
* performedDateTime = "2026-09-10"
* performer[0].actor = Reference(Practitioner/hti-radiologist-1)

Instance: hti-report-stopped-1
InstanceOf: HtiDiagnosticReport
Usage: #inline
* basedOn = Reference(ServiceRequest/hti-sr-report-1)
* status = #final
* code = $hti-report-type-cs#hti-report
* subject = Reference(Patient/hti-patient-1)
* issued = "2026-09-11T09:30:00+12:00"
* resultsInterpreter = Reference(Practitioner/hti-report-provider-1)
* conclusion = "Examination incomplete; no diagnostic sequences acquired. Recommend CT or MRI under sedation."
* extension[imagingTechnique].valueString = "MRI lumbar spine commenced; stopped after localiser sequences (client claustrophobic)."
* extension[reportFindings].valueString = "Localiser images only. No diagnostic assessment possible."

Instance: hti-report-stopped
InstanceOf: HtiReportBundle
Usage: #example
Description: "HTI Report - procedure stopped (claustrophobia); a report is still produced."
* type = #collection
* insert HtiEntry(serviceRequest, ServiceRequest, hti-sr-report-1)
* insert HtiEntry(procedure, Procedure, hti-proc-stopped-1)
* insert HtiEntry(diagnosticReport, DiagnosticReport, hti-report-stopped-1)
* insert HtiCommonEntries
* insert HtiEntry(practitioner, Practitioner, hti-radiologist-1)
* insert HtiEntry(practitioner, Practitioner, hti-report-provider-1)

// ---------- Report: not done (did not attend), no report ----------
Instance: hti-proc-not-done-1
InstanceOf: HtiProcedure
Usage: #inline
* basedOn = Reference(ServiceRequest/hti-sr-report-1)
* status = #not-done
* statusReason = $hti-procedure-status-reason-cs#client-did-not-attend
* code = $SCT#41333006 "MRI of lumbar spine with contrast"
* subject = Reference(Patient/hti-patient-1)
* performedDateTime = "2026-09-10"

Instance: hti-report-not-done
InstanceOf: HtiReportBundle
Usage: #example
Description: "HTI Report - client did not attend; no DiagnosticReport."
* type = #collection
* insert HtiEntry(serviceRequest, ServiceRequest, hti-sr-report-1)
* insert HtiEntry(procedure, Procedure, hti-proc-not-done-1)
* insert HtiCommonEntries
* insert HtiEntry(practitioner, Practitioner, hti-radiologist-1)

// ---------- Referral Decline ----------
Instance: hti-sr-decline-1
InstanceOf: HtiServiceRequestDecline
Usage: #inline
* insert HtiSR(#completed, 2026-09-05)
* extension[declineReason].valueCodeableConcept = $hti-referral-decline-reason-cs#client-not-contactable

Instance: hti-referral-decline
InstanceOf: HtiReferralDeclineBundle
Usage: #example
Description: "HTI Referral Decline - client could not be contacted."
* type = #collection
* insert HtiEntry(serviceRequest, ServiceRequest, hti-sr-decline-1)
* insert HtiCommonEntries
