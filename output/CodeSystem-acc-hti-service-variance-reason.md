# HTI Service Variance Reason - New Zealand ACC High Tech Imaging (HTI) Implementation Guide v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **HTI Service Variance Reason**

## CodeSystem: HTI Service Variance Reason (Experimental) 

| | |
| :--- | :--- |
| *Official URL*:http://hl7.org.nz/fhir/CodeSystem/acc-hti-service-variance-reason | *Version*:0.1.0 |
| Draft as of 2026-10-16 | *Computable Name*:AccHtiServiceVarianceReason |
| **Copyright/Legal**: ACC New Zealand 2026+; Licensed Under Creative Commons No Rights Reserved. | |

 
Reasons the delivered procedure differs from the requested procedure. 

 This Code system is referenced in the content logical definition of the following value sets: 

* [HTI Service Variance Reason](ValueSet-acc-hti-service-variance-reason.md)



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "acc-hti-service-variance-reason",
  "url" : "http://hl7.org.nz/fhir/CodeSystem/acc-hti-service-variance-reason",
  "version" : "0.1.0",
  "name" : "AccHtiServiceVarianceReason",
  "title" : "HTI Service Variance Reason",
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
  "description" : "Reasons the delivered procedure differs from the requested procedure.",
  "copyright" : "ACC New Zealand 2026+; Licensed Under Creative Commons No Rights Reserved.",
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 6,
  "concept" : [{
    "code" : "clinical-appropriateness",
    "display" : "Clinical appropriateness",
    "definition" : "A different modality/procedure was clinically more appropriate."
  },
  {
    "code" : "referrer-discussion",
    "display" : "Referrer discussion",
    "definition" : "Changed after discussion with, or confirmation from, the referring provider."
  },
  {
    "code" : "radiologist-protocol-change",
    "display" : "Radiologist protocol change",
    "definition" : "Changed following radiologist protocol or clinical judgement."
  },
  {
    "code" : "incorrect-referral-code",
    "display" : "Incorrect referral code",
    "definition" : "Requested service code was incorrect or did not match the clinical request."
  },
  {
    "code" : "requested-service-unavailable",
    "display" : "Requested service unavailable",
    "definition" : "Requested service was unavailable and an appropriate alternative was delivered."
  },
  {
    "code" : "other",
    "display" : "Other",
    "definition" : "Other reason - free-text description required."
  }]
}

```
