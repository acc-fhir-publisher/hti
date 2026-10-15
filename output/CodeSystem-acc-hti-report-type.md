# HTI Report Type - New Zealand ACC High Tech Imaging (HTI) Implementation Guide v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **HTI Report Type**

## CodeSystem: HTI Report Type (Experimental) 

| | |
| :--- | :--- |
| *Official URL*:http://hl7.org.nz/fhir/CodeSystem/acc-hti-report-type | *Version*:0.1.0 |
| Draft as of 2026-10-16 | *Computable Name*:AccHtiReportType |
| **Copyright/Legal**: ACC New Zealand 2026+; Licensed Under Creative Commons No Rights Reserved. | |

 
DiagnosticReport.code for HTI. 

 This Code system is referenced in the content logical definition of the following value sets: 

* [HTI Report Type](ValueSet-acc-hti-report-type.md)



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "acc-hti-report-type",
  "url" : "http://hl7.org.nz/fhir/CodeSystem/acc-hti-report-type",
  "version" : "0.1.0",
  "name" : "AccHtiReportType",
  "title" : "HTI Report Type",
  "status" : "draft",
  "experimental" : true,
  "date" : "2026-10-16",
  "publisher" : "Accident Compensation Corporation",
  "contact" : [{
    "name" : "Accident Compensation Corporation",
    "telecom" : [{
      "system" : "url",
      "value" : "https://www.acc.co.nz"
    },
    {
      "system" : "email",
      "value" : "integrationsupport@acc.co.nz"
    }]
  }],
  "description" : "DiagnosticReport.code for HTI.",
  "copyright" : "ACC New Zealand 2026+; Licensed Under Creative Commons No Rights Reserved.",
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 1,
  "concept" : [{
    "code" : "hti-report",
    "display" : "ACC HTI Diagnostic Report",
    "definition" : "Radiology report produced for an ACC High Tech Imaging service."
  }]
}

```
