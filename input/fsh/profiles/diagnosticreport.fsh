Profile: HtiDiagnosticReport
Parent: DiagnosticReport
Id: acc-hti-diagnosticreport
Title: "ACC HTI DiagnosticReport"
Description: "Metadata and key content of the radiology report produced for the HTI procedure. The PDF report itself is out of scope."
* insert Hti-Metadata
* basedOn 1..1
* basedOn only Reference(HtiServiceRequestExit)
* code from $hti-report-type-vs (required)
* code.coding 1..1
* code.coding = $hti-report-type-cs#hti-report
* subject 1..1
* subject only Reference(HtiPatient)
* issued 1..1
* issued ^short = "Report completed date (SC-037)"
* resultsInterpreter 1..*
* resultsInterpreter only Reference(HtiPractitioner)
* resultsInterpreter ^short = "Report provider (SC-040)"
* conclusion 1..1
* conclusion ^short = "Interpretation / comment / other (SC-046)"
* extension contains
    $hti-imaging-technique named imagingTechnique 1..1 and
    $hti-report-findings named reportFindings 1..1 and
    $hti-report-comparison named reportComparison 0..1 and
    $hti-report-delay-reason named reportDelayReason 0..1
* extension[reportDelayReason] ^comment = "Optional. Suppliers should provide it when the report is received by ACC more than 5 business days after the service delivered date; the ACC API does not enforce this (Data Points SC-039)."
