// Shared participants (inline, used inside example bundles)
Instance: hti-patient-1
InstanceOf: HtiPatient
Usage: #inline
* identifier[NHI].system = "https://standards.digital.health.nz/ns/nhi-id"
* identifier[NHI].value = "ZZZ1234"
* identifier[NHI].use = #official
* birthDate = "1982-03-12"
* name.use = #official
* name.family = "Taylor"
* name.given = "Alex"

Instance: hti-supplier-1
InstanceOf: HtiOrganization
Usage: #inline
* identifier[accVendorId].value = "G012345"
* identifier[accVendorId].use = #official
* identifier[orgId].value = "G012345"
* identifier[orgId].use = #official
* name = "Auckland Specialist Imaging Limited"

Instance: hti-facility-1
InstanceOf: HtiLocation
Usage: #inline
* identifier[accFacilityId].value = "F987654"
* identifier[accFacilityId].use = #official
* identifier[facId].value = "F987654"
* identifier[facId].use = #official
* name = "Auckland Central Imaging Clinic"

Instance: hti-referrer-1
InstanceOf: HtiPractitioner
Usage: #inline
* identifier[accProviderId].value = "90ZZLP"
* identifier[accProviderId].use = #official
* identifier[HPI].value = "90ZZLP"
* identifier[HPI].use = #official
* name.family = "Lee"
* name.given = "Morgan"

Instance: hti-radiologist-1
InstanceOf: HtiPractitioner
Usage: #inline
* identifier[accProviderId].value = "91ZABY"
* identifier[accProviderId].use = #official
* identifier[HPI].value = "91ZABY"
* identifier[HPI].use = #official
* name.family = "Patel"
* name.given = "Jamie"

Instance: hti-report-provider-1
InstanceOf: HtiPractitioner
Usage: #inline
* identifier[accProviderId].value = "92ZZRE"
* identifier[accProviderId].use = #official
* identifier[HPI].value = "92ZZRE"
* identifier[HPI].use = #official
* name.family = "Chen"
* name.given = "Riley"

RuleSet: HtiSR(status, decision)
* identifier[claimNumber].value = "AB12345678"
* status = {status}
* intent = #order
* code = $SCT#1361000087109 "Computed tomography of right hip with contrast"
* note.text = "Client presents with persistent right-sided hip pain following a workplace injury approximately six weeks ago. Symptoms have not improved despite conservative management and physiotherapy intervention. Plain radiographs have not identified a definitive fracture. CT imaging has been requested to assess for occult fracture, post-traumatic bony abnormality, degenerative change, or other pathology contributing to ongoing pain, reduced mobility, and inability to return to normal work duties."
* subject = Reference(Patient/hti-patient-1)
* requester = Reference(Practitioner/hti-referrer-1)
* performer = Reference(Organization/hti-supplier-1)
* locationReference = Reference(Location/hti-facility-1)
* extension[referralReceivedDate].valueDate = "2026-10-02"
* extension[referralDecisionDate].valueDate = "{decision}"

RuleSet: HtiSRCompleted(status, decision)
* identifier[claimNumber].value = "AB12345678"
* status = {status}
* intent = #order
* code = $SCT#1351000087106 "Computed tomography of right hip"
* note.text = "Client presents with persistent right-sided hip pain following a workplace injury approximately six weeks ago. Symptoms have not improved despite conservative management and physiotherapy intervention. Plain radiographs have not identified a definitive fracture. CT imaging has been requested to assess for occult fracture, post-traumatic bony abnormality, degenerative change, or other pathology contributing to ongoing pain, reduced mobility, and inability to return to normal work duties."
* subject = Reference(Patient/hti-patient-1)
* requester = Reference(Practitioner/hti-referrer-1)
* performer = Reference(Organization/hti-supplier-1)
* locationReference = Reference(Location/hti-facility-1)
* extension[referralReceivedDate].valueDate = "2026-10-02"
* extension[referralDecisionDate].valueDate = "{decision}"

RuleSet: HtiSRDecline(status, decision)
* identifier[claimNumber].value = "AB12345678"
* status = {status}
* intent = #order
* code = $SCT#1361000087109 "Computed tomography of right hip with contrast"
* note.text = "Client presents with persistent right-sided hip pain following a workplace injury approximately six weeks ago. Symptoms have not improved despite conservative management and physiotherapy intervention."
* subject = Reference(Patient/hti-patient-1)
* requester = Reference(Practitioner/hti-referrer-1)
* performer = Reference(Organization/hti-supplier-1)
* locationReference = Reference(Location/hti-facility-1)
* extension[referralReceivedDate].valueDate = "2026-10-02"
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
* insert HtiSR(#active, 2026-10-03)

Instance: hti-sr-report-completed-1
InstanceOf: HtiServiceRequestReport
Usage: #inline
* insert HtiSRCompleted(#active, 2026-10-03)

Instance: hti-proc-completed-1
InstanceOf: HtiProcedure
Usage: #inline
* basedOn = Reference(ServiceRequest/hti-sr-report-completed-1)
* identifier[accessionNumber].value = "ACC-EXIM-20261007-0042"
* status = #completed
* code = $SCT#1361000087109 "Computed tomography of right hip with contrast"
* subject = Reference(Patient/hti-patient-1)
* performedDateTime = "2026-10-07"
* performer[0].actor = Reference(Practitioner/hti-radiologist-1)
* extension[serviceVarianceReason].valueCodeableConcept = $hti-service-variance-reason-cs#other "Other"
* extension[serviceVarianceReason].valueCodeableConcept.text = "Needed to add contrast"
* extension[adverseEventType].valueString = "Nausea"

Instance: hti-report-1
InstanceOf: HtiDiagnosticReport
Usage: #inline
* basedOn = Reference(ServiceRequest/hti-sr-report-completed-1)
* status = #final
* code = $hti-report-type-cs#hti-report
* subject = Reference(Patient/hti-patient-1)
* issued = "2026-10-08T09:30:00+13:00"
* resultsInterpreter = Reference(Practitioner/hti-report-provider-1)
* conclusion = "Findings are consistent with mild degenerative osteoarthritic change involving the right hip. No acute fracture or other clinically significant abnormality is identified. Clinical correlation is recommended."
* extension[imagingTechnique].valueString = "CT examination of the pelvis and right hip was performed following intravenous contrast administration. Axial image acquisition was undertaken with multiplanar sagittal and coronal reconstructions. Images were reviewed on a diagnostic workstation by the reporting radiologist. Overall image quality was considered diagnostically adequate for interpretation."
* extension[reportFindings].valueString = "No acute fracture, dislocation, or destructive osseous lesion is identified. Mild degenerative change is present within the right hip joint with associated marginal osteophyte formation and minor joint space narrowing. No significant joint effusion is seen. Visualised pelvic structures are otherwise unremarkable. Surrounding soft tissues demonstrate no focal abnormality. There is no evidence of acute post-traumatic complication."
* extension[reportComparison].valueString = "Pelvis and right hip radiographs dated 18-Sep-2026 were available for comparison. No significant interval change is identified."
* extension[reportDelayReason].valueCodeableConcept = $hti-report-delay-reason-cs#technical-issue "Technical issue"

Instance: hti-report-completed
InstanceOf: HtiReportBundle
Usage: #example
Description: "HTI Report - procedure completed and reported; CT requested, CT with contrast delivered (variance reason supplied); accession number present."
* type = #collection
* insert HtiEntry(serviceRequest, ServiceRequest, hti-sr-report-completed-1)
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
* code = $SCT#1361000087109 "Computed tomography of right hip with contrast"
* subject = Reference(Patient/hti-patient-1)
* performedDateTime = "2026-10-07"
* performer[0].actor = Reference(Practitioner/hti-radiologist-1)

Instance: hti-report-stopped-1
InstanceOf: HtiDiagnosticReport
Usage: #inline
* basedOn = Reference(ServiceRequest/hti-sr-report-1)
* status = #final
* code = $hti-report-type-cs#hti-report
* subject = Reference(Patient/hti-patient-1)
* issued = "2026-10-08T09:30:00+13:00"
* resultsInterpreter = Reference(Practitioner/hti-report-provider-1)
* conclusion = "Scan couldn't be completed due to client claustrophobia."
* extension[imagingTechnique].valueString = "CT examination could not be completed because the client was claustrophobic."
* extension[reportFindings].valueString = "Scan couldn't be completed due to client claustrophobia"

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
* code = $SCT#1361000087109 "Computed tomography of right hip with contrast"
* subject = Reference(Patient/hti-patient-1)
* performedDateTime = "2026-10-07"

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
* insert HtiSRDecline(#completed, 2026-10-03)
* extension[declineReason].valueCodeableConcept = $hti-referral-decline-reason-cs#incomplete-referral

Instance: hti-referral-decline
InstanceOf: HtiReferralDeclineBundle
Usage: #example
Description: "HTI Referral Decline - incomplete referral."
* type = #collection
* insert HtiEntry(serviceRequest, ServiceRequest, hti-sr-decline-1)
* insert HtiCommonEntries
