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

Extension: HtiReferralDeclineReasonOther
Id: acc-hti-referral-decline-reason-other
Title: "Referral Decline Reason - Other"
Description: "Free-text decline reason when the coded reason is other (SC-019)."
* insert Hti-Metadata
* insert Hti-Extension-Context(ServiceRequest)
* insert Hti-Simple-Extension(string)
* valueString obeys hti-text-max-1000

Extension: HtiServiceNotCompletedOtherReason
Id: acc-hti-service-not-completed-other-reason
Title: "Service Not Completed Reason - Other"
Description: "Free-text reason when Procedure.statusReason is other (SC-025)."
* insert Hti-Metadata
* insert Hti-Extension-Context(Procedure)
* insert Hti-Simple-Extension(string)
* valueString obeys hti-text-max-1000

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
Description: "Free-text description of a self-identified adverse event (SC-043)."
* insert Hti-Metadata
* insert Hti-Extension-Context(Procedure)
* insert Hti-Simple-Extension(string)
* valueString obeys hti-text-max-1000

Extension: HtiServiceVarianceReasonOther
Id: acc-hti-service-variance-reason-other
Title: "Service Variance Reason - Other"
Description: "Free-text variance reason when the coded variance reason is other."
* insert Hti-Metadata
* insert Hti-Extension-Context(Procedure)
* insert Hti-Simple-Extension(string)
* valueString obeys hti-text-max-1000

Extension: HtiReportComparison
Id: acc-hti-report-comparison
Title: "Report Comparison"
Description: "Comparison with previous imaging (SC-044)."
* insert Hti-Metadata
* insert Hti-Extension-Context(DiagnosticReport)
* insert Hti-Simple-Extension(string)
* valueString obeys hti-text-max-1000

Extension: HtiReportFindings
Id: acc-hti-report-findings
Title: "Report Findings"
Description: "Body of the report describing what the radiologist observed (SC-045)."
* insert Hti-Metadata
* insert Hti-Extension-Context(DiagnosticReport)
* insert Hti-Simple-Extension(string)
* valueString obeys hti-text-max-1000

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

