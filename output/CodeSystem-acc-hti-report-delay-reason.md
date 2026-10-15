# HTI Report Delay Reason - New Zealand ACC High Tech Imaging (HTI) Implementation Guide v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **HTI Report Delay Reason**

## CodeSystem: HTI Report Delay Reason (Experimental) 

| | |
| :--- | :--- |
| *Official URL*:http://hl7.org.nz/fhir/CodeSystem/acc-hti-report-delay-reason | *Version*:0.1.0 |
| Draft as of 2026-10-16 | *Computable Name*:AccHtiReportDelayReason |
| **Copyright/Legal**: ACC New Zealand 2026+; Licensed Under Creative Commons No Rights Reserved. | |

 
Reasons a radiology report was provided outside the agreed timeframe. 

 This Code system is referenced in the content logical definition of the following value sets: 

* [HTI Report Delay Reason](ValueSet-acc-hti-report-delay-reason.md)



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "acc-hti-report-delay-reason",
  "url" : "http://hl7.org.nz/fhir/CodeSystem/acc-hti-report-delay-reason",
  "version" : "0.1.0",
  "name" : "AccHtiReportDelayReason",
  "title" : "HTI Report Delay Reason",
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
  "description" : "Reasons a radiology report was provided outside the agreed timeframe.",
  "copyright" : "ACC New Zealand 2026+; Licensed Under Creative Commons No Rights Reserved.",
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 5,
  "concept" : [{
    "code" : "radiologist-delay",
    "display" : "Radiologist delay",
    "definition" : "Delay due to radiologist completion/sign-off timing."
  },
  {
    "code" : "administration-delay",
    "display" : "Administration delay",
    "definition" : "Delay due to administrative processing or sending."
  },
  {
    "code" : "technical-issue",
    "display" : "Technical issue",
    "definition" : "Delay due to a system, integration or technical issue."
  },
  {
    "code" : "report-correction-required",
    "display" : "Report correction required",
    "definition" : "Delay due to an amendment or correction requirement."
  },
  {
    "code" : "other",
    "display" : "Other",
    "definition" : "Other reason."
  }]
}

```
