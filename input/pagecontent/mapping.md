Mapping of HTI business attributes to FHIR resources and elements.

| Business Label | Report | Decline | FHIR element |
|---|---|---|---|
| ACC Claim Number | Y | Y | ServiceRequest.identifier[claimNumber] |
| Client DOB | Y | Y | Patient.birthDate (1..1) |
| Client NHI | Y | Y | Patient.identifier[NHI] (0..1) |
| Supplier ID | Y | Y | ServiceRequest.performer -> Organization.identifier[accVendorId] + [orgId] |
| Facility ID | Y | Y | ServiceRequest.locationReference -> Location.identifier[accFacilityId] + [facId] |
| Referral Received Date | Y | Y | ServiceRequest.extension[referralReceivedDate] |
| Referring Provider ID | Y | Y | ServiceRequest.requester -> Practitioner.identifier[accProviderId] + [HPI] |
| Requested Procedure | Y | Y | ServiceRequest.code (ACC HTI Procedure: SNOMED CT descendants of 363679005) |
| Clinical Details | Y | Y | ServiceRequest.note.text |
| Referral Decision Date | Y | Y | ServiceRequest.extension[referralDecisionDate] |
| Decline Reason | - | Y | ServiceRequest.extension[declineReason] |
| Service Not Completed Reason | Y | - | Procedure.status + Procedure.statusReason |
| Service Delivered Date | Y | - | Procedure.performedDateTime (planned date when not-done) |
| Delivered Procedure | Y | - | Procedure.code (ACC HTI Procedure: SNOMED CT descendants of 363679005) |
| Delivered Non-Core Service Description | Y | - | Procedure.extension[nonCoreServiceDescription] |
| Accession Number | Y | - | Procedure.identifier[accessionNumber] (type ACSN) |
| Service Variance Reason (conditional) | Y | - | Procedure.extension[serviceVarianceReason] when Procedure.code differs from ServiceRequest.code |
| Service Delivered Provider ID | Y | - | Procedure.performer.actor -> Practitioner |
| Report Completed Date | Y | - | DiagnosticReport.issued |
| Report Delay Reason | Y | - | DiagnosticReport.extension[reportDelayReason] |
| Report Provider ID | Y | - | DiagnosticReport.resultsInterpreter -> Practitioner |
| Imaging Technique | Y | - | DiagnosticReport.extension[imagingTechnique] |
| Adverse Event Type | Y | - | Procedure.extension[adverseEventType] (free text) |
| Report Comparison | Y | - | DiagnosticReport.extension[reportComparison] |
| Report Findings | Y | - | DiagnosticReport.extension[reportFindings] |
| Interpretation / Comment | Y | - | DiagnosticReport.conclusion |
