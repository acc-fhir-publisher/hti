# HTI Referral Decline Reason - New Zealand ACC High Tech Imaging (HTI) Implementation Guide v0.2.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **HTI Referral Decline Reason**

## CodeSystem: HTI Referral Decline Reason (Experimental) 

| | |
| :--- | :--- |
| *Official URL*:http://hl7.org.nz/fhir/CodeSystem/acc-hti-referral-decline-reason | *Version*:0.2.0 |
| Draft as of 2026-11-11 | *Computable Name*:AccHtiReferralDeclineReason |
| **Copyright/Legal**: ACC New Zealand 2026+; Licensed Under Creative Commons No Rights Reserved. | |

 
Coded reasons an HTI supplier declined a referral. 

 This Code system is referenced in the content logical definition of the following value sets: 

* [HTI Referral Decline Reason](ValueSet-acc-hti-referral-decline-reason.md)



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "acc-hti-referral-decline-reason",
  "url" : "http://hl7.org.nz/fhir/CodeSystem/acc-hti-referral-decline-reason",
  "version" : "0.2.0",
  "name" : "AccHtiReferralDeclineReason",
  "title" : "HTI Referral Decline Reason",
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
  "description" : "Coded reasons an HTI supplier declined a referral.",
  "copyright" : "ACC New Zealand 2026+; Licensed Under Creative Commons No Rights Reserved.",
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 7,
  "concept" : [{
    "code" : "incomplete-referral",
    "display" : "Incomplete referral",
    "definition" : "Referral does not contain required information."
  },
  {
    "code" : "inappropriate-referral",
    "display" : "Inappropriate referral",
    "definition" : "Referral is not clinically appropriate for the requested HTI service."
  },
  {
    "code" : "client-not-contactable",
    "display" : "Client could not be contacted",
    "definition" : "Supplier could not contact the client after agreed attempts."
  },
  {
    "code" : "client-declined",
    "display" : "Client declined",
    "definition" : "Client declined to proceed with the service (prior to service occurring)."
  },
  {
    "code" : "not-eligible",
    "display" : "Not eligible",
    "definition" : "Referral does not meet eligibility or contractual entry criteria."
  },
  {
    "code" : "acc-prior-approval-declined",
    "display" : "ACC prior approval declined",
    "definition" : "ACC prior approval was declined or not available."
  },
  {
    "code" : "other",
    "display" : "Other",
    "definition" : "Other reason - free-text description required."
  }]
}

```
