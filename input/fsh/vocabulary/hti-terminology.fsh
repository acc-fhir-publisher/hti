ValueSet: AccHtiProcedureVS
Id: acc-hti-procedure
Title: "ACC HTI Procedure Value Set"
Description: "SNOMED CT procedure concepts allowed for HTI requested and delivered procedures: all descendants of 363679005 |Imaging (procedure)|. The latest New Zealand Edition of SNOMED CT is to be used."
* ^url = $hti-procedure-vs
* insert Hti-Metadata
* include codes from system $SCT where concept is-a #363679005 "Imaging (procedure)"

CodeSystem: AccHtiProcedureStatusReason
Id: acc-hti-procedure-status-reason
Title: "HTI Procedure Status Reason Code System"
Description: "Reasons an HTI imaging procedure was not done or was stopped (Procedure.statusReason)."
* ^url = $hti-procedure-status-reason-cs
* ^caseSensitive = true
* insert Hti-Metadata
* #client-did-not-attend "Client did not attend" "Client did not attend the scheduled HTI service and did not cancel prior. (not-done)"
* #client-cancelled "Client cancelled" "Client cancelled before the scheduled HTI service date. (not-done)"
* #supplier-cancelled "Supplier cancelled" "Supplier cancelled or was not able to perform the service. (not-done)"
* #unable-to-contact-client "Unable to contact client" "Supplier could not contact the client to arrange the service. (not-done)"
* #service-no-longer-required "Service no longer required" "Service was no longer required by the time of appointment or decision. (not-done)"
* #infrastructure-issue "Infrastructure issue" "Infrastructure (e.g. power or machine) issue prevented or interrupted the service. (not-done or stopped)"
* #contraindication "Contraindication" "Service could not proceed (was stopped) due to a clinical contraindication. (stopped)"
* #claustrophobia "Claustrophobia" "Service was stopped because the client could not tolerate the procedure (e.g. claustrophobia). (stopped)"
* #other "Other" "Other reason. (not-done or stopped)"

ValueSet: AccHtiProcedureStatusReasonVS
Id: acc-hti-procedure-status-reason
Title: "HTI Procedure Status Reason Value Set"
Description: "All HTI procedure status reasons. Allowed codes per Procedure.status are constrained by invariants hti-proc-2 and hti-proc-3."
* ^url = $hti-procedure-status-reason-vs
* insert Hti-Metadata
* include codes from system $hti-procedure-status-reason-cs

ValueSet: AccHtiNotDoneReasonVS
Id: acc-hti-not-done-reason
Title: "HTI Not-Done Reason Value Set"
Description: "Reasons allowed when Procedure.status = not-done."
* ^url = $hti-not-done-reason-vs
* insert Hti-Metadata
* $hti-procedure-status-reason-cs#client-did-not-attend
* $hti-procedure-status-reason-cs#client-cancelled
* $hti-procedure-status-reason-cs#supplier-cancelled
* $hti-procedure-status-reason-cs#unable-to-contact-client
* $hti-procedure-status-reason-cs#service-no-longer-required
* $hti-procedure-status-reason-cs#infrastructure-issue
* $hti-procedure-status-reason-cs#other

ValueSet: AccHtiStoppedReasonVS
Id: acc-hti-stopped-reason
Title: "HTI Stopped Reason Value Set"
Description: "Reasons allowed when Procedure.status = stopped."
* ^url = $hti-stopped-reason-vs
* insert Hti-Metadata
* $hti-procedure-status-reason-cs#contraindication
* $hti-procedure-status-reason-cs#claustrophobia
* $hti-procedure-status-reason-cs#infrastructure-issue
* $hti-procedure-status-reason-cs#other

ValueSet: AccHtiProcedureStatusVS
Id: acc-hti-procedure-status
Title: "HTI Procedure Status Value Set"
Description: "Procedure.status values allowed for HTI (Service Completion Code)."
* ^url = $hti-procedure-status-vs
* insert Hti-Metadata
* $event-status#completed
* $event-status#stopped
* $event-status#not-done

CodeSystem: AccHtiReferralDeclineReason
Id: acc-hti-referral-decline-reason
Title: "HTI Referral Decline Reason Code System"
Description: "Coded reasons an HTI supplier declined a referral."
* ^url = $hti-referral-decline-reason-cs
* ^caseSensitive = true
* insert Hti-Metadata
* #incomplete-referral "Incomplete referral" "Referral does not contain required information."
* #inappropriate-referral "Inappropriate referral" "Referral is not clinically appropriate for the requested HTI service."
* #client-not-contactable "Client could not be contacted" "Supplier could not contact the client after agreed attempts."
* #client-declined "Client declined" "Client declined to proceed with the service (prior to service occurring)."
* #not-eligible "Not eligible" "Referral does not meet eligibility or contractual entry criteria."
* #acc-prior-approval-declined "ACC prior approval declined" "ACC prior approval was declined or not available."
* #other "Other" "Other reason."

ValueSet: AccHtiReferralDeclineReasonVS
Id: acc-hti-referral-decline-reason
Title: "HTI Referral Decline Reason Value Set"
Description: "HTI referral decline reasons."
* ^url = $hti-referral-decline-reason-vs
* insert Hti-Metadata
* include codes from system $hti-referral-decline-reason-cs
CodeSystem: AccHtiServiceVarianceReason
Id: acc-hti-service-variance-reason
Title: "HTI Service Variance Reason Code System"
Description: "Reasons the delivered procedure differs from the requested procedure."
* ^url = $hti-service-variance-reason-cs
* ^caseSensitive = true
* insert Hti-Metadata
* #appropriateness "Clinical appropriateness" "A different modality/procedure was clinically more appropriate."
* #referrer-discussion "Referrer discussion" "Changed after discussion with, or confirmation from, the referring provider."
* #protocol-change "Radiologist protocol change" "Changed following radiologist protocol or clinical judgement."
* #incorrect-referral "Incorrect referral code" "Requested service code was incorrect or did not match the clinical request."
* #service-unavailable "Requested service unavailable" "Requested service was unavailable and an appropriate alternative was delivered."
* #other "Other" "Other agreed reason."

ValueSet: AccHtiServiceVarianceReasonVS
Id: acc-hti-service-variance-reason
Title: "HTI Service Variance Reason Value Set"
Description: "HTI service variance reasons."
* ^url = $hti-service-variance-reason-vs
* insert Hti-Metadata
* include codes from system $hti-service-variance-reason-cs
CodeSystem: AccHtiReportDelayReason
Id: acc-hti-report-delay-reason
Title: "HTI Report Delay Reason Code System"
Description: "Reasons a radiology report was provided outside the agreed timeframe."
* ^url = $hti-report-delay-reason-cs
* ^caseSensitive = true
* insert Hti-Metadata
* #radiologist-delay "Radiologist delay" "Delay due to radiologist completion/sign-off timing."
* #administration-delay "Administration delay" "Delay due to administrative processing or sending."
* #technical-issue "Technical issue" "Delay due to a system, integration or technical issue."
* #correction-required "Report correction required" "Delay due to an amendment or correction requirement."
* #other "Other" "Other reason."

ValueSet: AccHtiReportDelayReasonVS
Id: acc-hti-report-delay-reason
Title: "HTI Report Delay Reason Value Set"
Description: "HTI report delay reasons."
* ^url = $hti-report-delay-reason-vs
* insert Hti-Metadata
* include codes from system $hti-report-delay-reason-cs
CodeSystem: AccHtiReportType
Id: acc-hti-report-type
Title: "HTI Report Type Code System"
Description: "DiagnosticReport.code for HTI."
* ^url = $hti-report-type-cs
* ^caseSensitive = true
* insert Hti-Metadata
* #hti-report "ACC HTI Diagnostic Report" "Radiology report produced for an ACC High Tech Imaging service."

ValueSet: AccHtiReportTypeVS
Id: acc-hti-report-type
Title: "HTI Report Type Value Set"
Description: "Single-value value set for DiagnosticReport.code."
* ^url = $hti-report-type-vs
* insert Hti-Metadata
* $hti-report-type-cs#hti-report
