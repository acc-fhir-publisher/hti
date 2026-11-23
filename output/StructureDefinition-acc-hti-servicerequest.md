# ACC HTI ServiceRequest (base) - New Zealand ACC High Tech Imaging (HTI) Implementation Guide v0.4.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **ACC HTI ServiceRequest (base)**

## Resource Profile: ACC HTI ServiceRequest (base) ( Experimental ) 

| | |
| :--- | :--- |
| *Official URL*:http://hl7.org.nz/fhir/StructureDefinition/acc-hti-servicerequest | *Version*:0.4.0 |
| Draft as of 2026-11-18 | *Computable Name*:HtiServiceRequest |
| **Copyright/Legal**: ACC New Zealand 2026+; Licensed Under Creative Commons No Rights Reserved. | |

 
Common constraints for the HTI referral received by the supplier and the supplier’s interpretation of it. Specialised by the Report and Referral Decline profiles. 

**Usages:**

* Derived from this Profile: [ACC HTI ServiceRequest - Referral Decline](StructureDefinition-acc-hti-servicerequest-decline.md) and [ACC HTI ServiceRequest - Report](StructureDefinition-acc-hti-servicerequest-report.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/hl7.org.nz.fhir.ig.hti|current/StructureDefinition/StructureDefinition-acc-hti-servicerequest.json)

### Formal Views of Profile Content

 [Description of Profiles, Differentials, Snapshots and how the different presentations work](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](StructureDefinition-acc-hti-servicerequest.csv), [Excel](StructureDefinition-acc-hti-servicerequest.xlsx), [Schematron](StructureDefinition-acc-hti-servicerequest.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "acc-hti-servicerequest",
  "url" : "http://hl7.org.nz/fhir/StructureDefinition/acc-hti-servicerequest",
  "version" : "0.4.0",
  "name" : "HtiServiceRequest",
  "title" : "ACC HTI ServiceRequest (base)",
  "status" : "draft",
  "experimental" : true,
  "date" : "2026-11-18",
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
  "description" : "Common constraints for the HTI referral received by the supplier and the supplier's interpretation of it. Specialised by the Report and Referral Decline profiles.",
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
  "baseDefinition" : "http://hl7.org/fhir/StructureDefinition/ServiceRequest",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "ServiceRequest",
      "path" : "ServiceRequest",
      "constraint" : [{
        "key" : "hti-sr-1",
        "severity" : "error",
        "human" : "Referral decision date must not be before referral received date.",
        "expression" : "extension('http://hl7.org.nz/fhir/StructureDefinition/acc-hti-referral-decision-date').value >= extension('http://hl7.org.nz/fhir/StructureDefinition/acc-hti-referral-received-date').value",
        "source" : "http://hl7.org.nz/fhir/StructureDefinition/acc-hti-servicerequest"
      }]
    },
    {
      "id" : "ServiceRequest.extension",
      "path" : "ServiceRequest.extension",
      "slicing" : {
        "discriminator" : [{
          "type" : "value",
          "path" : "url"
        }],
        "ordered" : false,
        "rules" : "open"
      },
      "min" : 2
    },
    {
      "id" : "ServiceRequest.extension:referralReceivedDate",
      "path" : "ServiceRequest.extension",
      "sliceName" : "referralReceivedDate",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "Extension",
        "profile" : ["http://hl7.org.nz/fhir/StructureDefinition/acc-hti-referral-received-date"]
      }]
    },
    {
      "id" : "ServiceRequest.extension:referralDecisionDate",
      "path" : "ServiceRequest.extension",
      "sliceName" : "referralDecisionDate",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "Extension",
        "profile" : ["http://hl7.org.nz/fhir/StructureDefinition/acc-hti-referral-decision-date"]
      }]
    },
    {
      "id" : "ServiceRequest.identifier",
      "path" : "ServiceRequest.identifier",
      "slicing" : {
        "discriminator" : [{
          "type" : "value",
          "path" : "system"
        }],
        "rules" : "open"
      },
      "min" : 1
    },
    {
      "id" : "ServiceRequest.identifier:claimNumber",
      "path" : "ServiceRequest.identifier",
      "sliceName" : "claimNumber",
      "short" : "ACC45 claim number (SC-002)",
      "min" : 1,
      "max" : "1"
    },
    {
      "id" : "ServiceRequest.identifier:claimNumber.system",
      "path" : "ServiceRequest.identifier.system",
      "min" : 1,
      "fixedUri" : "https://standards.digital.health.nz/ns/acc-45-number"
    },
    {
      "id" : "ServiceRequest.identifier:claimNumber.value",
      "path" : "ServiceRequest.identifier.value",
      "min" : 1
    },
    {
      "id" : "ServiceRequest.intent",
      "path" : "ServiceRequest.intent",
      "fixedCode" : "order"
    },
    {
      "id" : "ServiceRequest.code",
      "path" : "ServiceRequest.code",
      "short" : "Requested procedure (SNOMED CT) (SC-012)",
      "min" : 1,
      "binding" : {
        "strength" : "required",
        "valueSet" : "http://hl7.org.nz/fhir/ValueSet/acc-hti-procedure"
      }
    },
    {
      "id" : "ServiceRequest.subject",
      "path" : "ServiceRequest.subject",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://hl7.org.nz/fhir/StructureDefinition/acc-hti-patient"]
      }]
    },
    {
      "id" : "ServiceRequest.requester",
      "path" : "ServiceRequest.requester",
      "short" : "Referring provider (SC-009)",
      "min" : 1,
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://hl7.org.nz/fhir/StructureDefinition/acc-hti-practitioner"]
      }]
    },
    {
      "id" : "ServiceRequest.performer",
      "path" : "ServiceRequest.performer",
      "short" : "HTI supplier (SC-005)",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://hl7.org.nz/fhir/StructureDefinition/acc-hti-organization"]
      }]
    },
    {
      "id" : "ServiceRequest.locationReference",
      "path" : "ServiceRequest.locationReference",
      "short" : "Facility (SC-007)",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://hl7.org.nz/fhir/StructureDefinition/acc-hti-location"]
      }]
    },
    {
      "id" : "ServiceRequest.note",
      "path" : "ServiceRequest.note",
      "min" : 1,
      "max" : "1"
    },
    {
      "id" : "ServiceRequest.note.text",
      "path" : "ServiceRequest.note.text",
      "short" : "Description of requested service / indications (SC-013)"
    }]
  }
}

```
