Extension: HtiReferralReceivedDate
Id: acc-hti-referral-received-date
Title: "Referral Received Date"
Description: "Date the HTI supplier received the referral (SC-008)."
* insert Hti-Metadata
* insert Hti-Extension-Context(ServiceRequest)
* insert Hti-Simple-Extension(date)
* valueDate obeys hti-date-not-in-future

Extension: HtiReferralDecisionDate
Id: acc-hti-referral-decision-date
Title: "Referral Decision Date"
Description: "Date the supplier made a decision on the referral (SC-016)."
* insert Hti-Metadata
* insert Hti-Extension-Context(ServiceRequest)
* insert Hti-Simple-Extension(date)
* valueDate obeys hti-date-not-in-future

Extension: HtiFirstClientContactAttemptDate
Id: acc-hti-first-client-contact-attempt-date
Title: "First Client Contact Attempt Date"
Description: "Date the supplier first attempted to contact the client (SC-015). Required when the decline reason is client-not-contactable."
* insert Hti-Metadata
* insert Hti-Extension-Context(ServiceRequest)
* insert Hti-Simple-Extension(date)
* valueDate obeys hti-date-not-in-future


Extension: HtiNonCoreServiceDescription
Id: acc-hti-non-core-service-description
Title: "Delivered Non-Core Service Description"
Description: "Description of a delivered non-core service (SC-029)."
* insert Hti-Metadata
* insert Hti-Extension-Context(Procedure)
* insert Hti-Simple-Extension(string)
* valueString obeys hti-text-max-1000

Extension: HtiAdverseEventType
Id: acc-hti-adverse-event-type
Title: "Adverse Event Type"
Description: "Free-text description of a self-identified adverse event (FHIR Alignment v0.3 s4.2)."
* insert Hti-Metadata
* insert Hti-Extension-Context(Procedure)
* insert Hti-Simple-Extension(string)
* valueString obeys hti-text-max-1000

Extension: HtiImagingTechnique
Id: acc-hti-imaging-technique
Title: "Imaging Technique"
Description: "The modality with a detailed description of what was undertaken (SC-042). Mandatory on every HTI DiagnosticReport."
* insert Hti-Metadata
* insert Hti-Extension-Context(DiagnosticReport)
* insert Hti-Simple-Extension(string)
* valueString obeys hti-text-max-1000

Extension: HtiReportComparison
Id: acc-hti-report-comparison
Title: "Report Comparison"
Description: "Comparison with previous imaging (SC-044)."
* insert Hti-Metadata
* insert Hti-Extension-Context(DiagnosticReport)
* insert Hti-Simple-Extension(string)

Extension: HtiReportFindings
Id: acc-hti-report-findings
Title: "Report Findings"
Description: "Body of the report describing what the radiologist observed (SC-045)."
* insert Hti-Metadata
* insert Hti-Extension-Context(DiagnosticReport)
* insert Hti-Simple-Extension(string)

Extension: HtiReferralDeclineReason
Id: acc-hti-referral-decline-reason
Title: "Referral Decline Reason"
Description: "Coded reason the supplier declined the referral (SC-018)."
* insert Hti-Metadata
* insert Hti-Extension-Context(ServiceRequest)
* insert Hti-Simple-Extension(CodeableConcept)
* valueCodeableConcept from $hti-referral-decline-reason-vs (required)
* valueCodeableConcept.coding 1..1

Extension: HtiServiceVarianceReason
Id: acc-hti-service-variance-reason
Title: "Service Variance Reason"
Description: "Coded reason the delivered procedure differs from the requested procedure (SC-031)."
* insert Hti-Metadata
* insert Hti-Extension-Context(Procedure)
* insert Hti-Simple-Extension(CodeableConcept)
* valueCodeableConcept from $hti-service-variance-reason-vs (required)
* valueCodeableConcept.coding 1..1

Extension: HtiReportDelayReason
Id: acc-hti-report-delay-reason
Title: "Report Delay Reason"
Description: "Coded reason the report was provided outside the agreed timeframe (SC-039)."
* insert Hti-Metadata
* insert Hti-Extension-Context(DiagnosticReport)
* insert Hti-Simple-Extension(CodeableConcept)
* valueCodeableConcept from $hti-report-delay-reason-vs (required)
* valueCodeableConcept.coding 1..1

