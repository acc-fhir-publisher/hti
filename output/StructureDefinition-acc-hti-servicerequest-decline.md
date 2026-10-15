# ACC HTI ServiceRequest - Referral Decline - New Zealand ACC High Tech Imaging (HTI) Implementation Guide v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **ACC HTI ServiceRequest - Referral Decline**

## Resource Profile: ACC HTI ServiceRequest - Referral Decline ( Experimental ) 

| | |
| :--- | :--- |
| *Official URL*:http://hl7.org.nz/fhir/StructureDefinition/acc-hti-servicerequest-decline | *Version*:0.1.0 |
| Draft as of 2026-10-16 | *Computable Name*:HtiServiceRequestDecline |
| **Copyright/Legal**: ACC New Zealand 2026+; Licensed Under Creative Commons No Rights Reserved. | |

 
An HTI referral declined by the supplier, with the decline reason. 

**Usages:**

* Use this Profile: [ACC HTI Referral Decline Bundle](StructureDefinition-acc-hti-referral-decline-bundle.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/hl7.org.nz.fhir.ig.hti|current/StructureDefinition/StructureDefinition-acc-hti-servicerequest-decline.json)

### Formal Views of Profile Content

 [Description of Profiles, Differentials, Snapshots and how the different presentations work](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](StructureDefinition-acc-hti-servicerequest-decline.csv), [Excel](StructureDefinition-acc-hti-servicerequest-decline.xlsx), [Schematron](StructureDefinition-acc-hti-servicerequest-decline.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "acc-hti-servicerequest-decline",
  "url" : "http://hl7.org.nz/fhir/StructureDefinition/acc-hti-servicerequest-decline",
  "version" : "0.1.0",
  "name" : "HtiServiceRequestDecline",
  "title" : "ACC HTI ServiceRequest - Referral Decline",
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
  "description" : "An HTI referral declined by the supplier, with the decline reason.",
  "copyright" : "ACC New Zealand 2026+; Licensed Under Creative Commons No Rights Reserved.",
  "fhirVersion" : "4.0.1",
  "mapping" : [{
    "identity" : "workflow",
    "uri" : "http://hl7.org/fhir/workflow",
    "name" : "Workflow Pattern"
  },
  {
    "identity" : "v2",
    "uri" : "http://hl7.org/v2",
    "name" : "HL7 v2 Mapping"
  },
  {
    "identity" : "rim",
    "uri" : "http://hl7.org/v3",
    "name" : "RIM Mapping"
  },
  {
    "identity" : "w5",
    "uri" : "http://hl7.org/fhir/fivews",
    "name" : "FiveWs Pattern Mapping"
  },
  {
    "identity" : "quick",
    "uri" : "http://siframework.org/cqf",
    "name" : "Quality Improvement and Clinical Knowledge (QUICK)"
  }],
  "kind" : "resource",
  "abstract" : false,
  "type" : "ServiceRequest",
  "baseDefinition" : "http://hl7.org.nz/fhir/StructureDefinition/acc-hti-servicerequest",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "ServiceRequest",
      "path" : "ServiceRequest",
      "constraint" : [{
        "key" : "hti-srd-1",
        "severity" : "error",
        "human" : "Decline Reason - Other must be supplied if, and only if, the decline reason is 'other'.",
        "expression" : "extension('http://hl7.org.nz/fhir/StructureDefinition/acc-hti-referral-decline-reason').value.coding.where(code='other').exists() = extension('http://hl7.org.nz/fhir/StructureDefinition/acc-hti-referral-decline-reason-other').exists()",
        "source" : "http://hl7.org.nz/fhir/StructureDefinition/acc-hti-servicerequest-decline"
      },
      {
        "key" : "hti-srd-2",
        "severity" : "error",
        "human" : "First client contact attempt date is required when the decline reason is 'client-not-contactable'.",
        "expression" : "extension('http://hl7.org.nz/fhir/StructureDefinition/acc-hti-referral-decline-reason').value.coding.where(code='client-not-contactable').exists() implies extension('http://hl7.org.nz/fhir/StructureDefinition/acc-hti-first-client-contact-attempt-date').exists()",
        "source" : "http://hl7.org.nz/fhir/StructureDefinition/acc-hti-servicerequest-decline"
      }]
    },
    {
      "id" : "ServiceRequest.extension",
      "path" : "ServiceRequest.extension",
      "min" : 3
    },
    {
      "id" : "ServiceRequest.extension:declineReason",
      "path" : "ServiceRequest.extension",
      "sliceName" : "declineReason",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "Extension",
        "profile" : ["http://hl7.org.nz/fhir/StructureDefinition/acc-hti-referral-decline-reason"]
      }]
    },
    {
      "id" : "ServiceRequest.extension:declineReasonOther",
      "path" : "ServiceRequest.extension",
      "sliceName" : "declineReasonOther",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Extension",
        "profile" : ["http://hl7.org.nz/fhir/StructureDefinition/acc-hti-referral-decline-reason-other"]
      }]
    },
    {
      "id" : "ServiceRequest.extension:firstClientContactAttemptDate",
      "path" : "ServiceRequest.extension",
      "sliceName" : "firstClientContactAttemptDate",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Extension",
        "profile" : ["http://hl7.org.nz/fhir/StructureDefinition/acc-hti-first-client-contact-attempt-date"]
      }]
    },
    {
      "id" : "ServiceRequest.status",
      "path" : "ServiceRequest.status",
      "fixedCode" : "completed"
    }]
  }
}

```
