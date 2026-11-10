# HTI Procedure Status Reason - New Zealand ACC High Tech Imaging (HTI) Implementation Guide v0.2.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **HTI Procedure Status Reason**

## CodeSystem: HTI Procedure Status Reason (Experimental) 

| | |
| :--- | :--- |
| *Official URL*:http://hl7.org.nz/fhir/CodeSystem/acc-hti-procedure-status-reason | *Version*:0.2.0 |
| Draft as of 2026-11-11 | *Computable Name*:AccHtiProcedureStatusReason |
| **Copyright/Legal**: ACC New Zealand 2026+; Licensed Under Creative Commons No Rights Reserved. | |

 
Reasons an HTI imaging procedure was not done or was stopped (Procedure.statusReason). FHIR Alignment v0.1 Appendix 2. 

 This Code system is referenced in the content logical definition of the following value sets: 

* [HTI Not-Done Reason](ValueSet-acc-hti-not-done-reason.md)
* [HTI Procedure Status Reason](ValueSet-acc-hti-procedure-status-reason.md)
* [HTI Stopped Reason](ValueSet-acc-hti-stopped-reason.md)



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "acc-hti-procedure-status-reason",
  "url" : "http://hl7.org.nz/fhir/CodeSystem/acc-hti-procedure-status-reason",
  "version" : "0.2.0",
  "name" : "AccHtiProcedureStatusReason",
  "title" : "HTI Procedure Status Reason",
  "status" : "draft",
  "experimental" : true,
  "date" : "2026-11-11",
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
  "description" : "Reasons an HTI imaging procedure was not done or was stopped (Procedure.statusReason). FHIR Alignment v0.1 Appendix 2.",
  "copyright" : "ACC New Zealand 2026+; Licensed Under Creative Commons No Rights Reserved.",
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 9,
  "concept" : [{
    "code" : "client-did-not-attend",
    "display" : "Client did not attend",
    "definition" : "Client did not attend the scheduled HTI service and did not cancel prior. (not-done)"
  },
  {
    "code" : "client-cancelled",
    "display" : "Client cancelled",
    "definition" : "Client cancelled before the scheduled HTI service date. (not-done)"
  },
  {
    "code" : "supplier-cancelled",
    "display" : "Supplier cancelled",
    "definition" : "Supplier cancelled or was not able to perform the service. (not-done)"
  },
  {
    "code" : "unable-to-contact-client",
    "display" : "Unable to contact client",
    "definition" : "Supplier could not contact the client to arrange the service. (not-done)"
  },
  {
    "code" : "service-no-longer-required",
    "display" : "Service no longer required",
    "definition" : "Service was no longer required by the time of appointment or decision. (not-done)"
  },
  {
    "code" : "infrastructure-issue",
    "display" : "Infrastructure issue",
    "definition" : "Infrastructure (e.g. power or machine) issue prevented or interrupted the service. (not-done or stopped)"
  },
  {
    "code" : "contraindication",
    "display" : "Contraindication",
    "definition" : "Service could not proceed (was stopped) due to a clinical contraindication. (stopped)"
  },
  {
    "code" : "claustrophobia",
    "display" : "Claustrophobia",
    "definition" : "Service was stopped because the client could not tolerate the procedure (e.g. claustrophobia). (stopped)"
  },
  {
    "code" : "other",
    "display" : "Other",
    "definition" : "Other reason - free-text description required. (not-done or stopped)"
  }]
}

```
