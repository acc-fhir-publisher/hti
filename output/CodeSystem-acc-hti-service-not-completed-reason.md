# HTI Service Not Completed Reason - New Zealand ACC High Tech Imaging (HTI) Implementation Guide v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **HTI Service Not Completed Reason**

## CodeSystem: HTI Service Not Completed Reason (Experimental) 

| | |
| :--- | :--- |
| *Official URL*:http://hl7.org.nz/fhir/CodeSystem/acc-hti-service-not-completed-reason | *Version*:0.1.0 |
| Draft as of 2026-10-16 | *Computable Name*:AccHtiServiceNotCompletedReason |
| **Copyright/Legal**: ACC New Zealand 2026+; Licensed Under Creative Commons No Rights Reserved. | |

 
Reasons an HTI imaging procedure was not done or was stopped (Procedure.statusReason). 

 This Code system is referenced in the content logical definition of the following value sets: 

* [HTI Not-Done Reason](ValueSet-acc-hti-not-done-reason.md)
* [HTI Service Not Completed Reason](ValueSet-acc-hti-service-not-completed-reason.md)
* [HTI Stopped Reason](ValueSet-acc-hti-stopped-reason.md)



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "acc-hti-service-not-completed-reason",
  "url" : "http://hl7.org.nz/fhir/CodeSystem/acc-hti-service-not-completed-reason",
  "version" : "0.1.0",
  "name" : "AccHtiServiceNotCompletedReason",
  "title" : "HTI Service Not Completed Reason",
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
  "description" : "Reasons an HTI imaging procedure was not done or was stopped (Procedure.statusReason).",
  "copyright" : "ACC New Zealand 2026+; Licensed Under Creative Commons No Rights Reserved.",
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 8,
  "concept" : [{
    "code" : "did-not-attend",
    "display" : "Did not attend",
    "definition" : "Client did not attend the scheduled HTI service and did not cancel prior."
  },
  {
    "code" : "client-cancelled",
    "display" : "Client cancelled",
    "definition" : "Client cancelled before the scheduled HTI service date."
  },
  {
    "code" : "supplier-cancelled",
    "display" : "Supplier cancelled",
    "definition" : "Supplier cancelled or was not able to perform the service."
  },
  {
    "code" : "unable-to-contact-client",
    "display" : "Unable to contact client",
    "definition" : "Supplier could not contact the client to arrange the service."
  },
  {
    "code" : "service-no-longer-required",
    "display" : "Service no longer required",
    "definition" : "Service was no longer required by the time of appointment or decision."
  },
  {
    "code" : "contraindication",
    "display" : "Contraindication",
    "definition" : "Service could not proceed (was stopped) due to a clinical contraindication."
  },
  {
    "code" : "claustrophobia",
    "display" : "Claustrophobia",
    "definition" : "Service was stopped because the client could not tolerate the procedure (e.g. claustrophobia)."
  },
  {
    "code" : "other",
    "display" : "Other",
    "definition" : "Other reason - free-text description required."
  }]
}

```
