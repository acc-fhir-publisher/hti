# ACC HTI Practitioner - New Zealand ACC High Tech Imaging (HTI) Implementation Guide v0.4.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **ACC HTI Practitioner**

## Resource Profile: ACC HTI Practitioner ( Experimental ) 

| | |
| :--- | :--- |
| *Official URL*:http://hl7.org.nz/fhir/StructureDefinition/acc-hti-practitioner | *Version*:0.4.0 |
| Draft as of 2026-11-18 | *Computable Name*:HtiPractitioner |
| **Copyright/Legal**: ACC New Zealand 2026+; Licensed Under Creative Commons No Rights Reserved. | |

 
A practitioner participating in the HTI pathway: referring provider, radiologist (service delivered provider) or report provider. ACC Provider ID and HPI CPN are both mandatory. 

**Usages:**

* Use this Profile: [ACC HTI Referral Decline Bundle](StructureDefinition-acc-hti-referral-decline-bundle.md) and [ACC HTI Report Bundle](StructureDefinition-acc-hti-report-bundle.md)
* Refer to this Profile: [ACC HTI DiagnosticReport](StructureDefinition-acc-hti-diagnosticreport.md), [ACC HTI Procedure](StructureDefinition-acc-hti-procedure.md) and [ACC HTI ServiceRequest (base)](StructureDefinition-acc-hti-servicerequest.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/hl7.org.nz.fhir.ig.hti|current/StructureDefinition/StructureDefinition-acc-hti-practitioner.json)

### Formal Views of Profile Content

 [Description of Profiles, Differentials, Snapshots and how the different presentations work](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](StructureDefinition-acc-hti-practitioner.csv), [Excel](StructureDefinition-acc-hti-practitioner.xlsx), [Schematron](StructureDefinition-acc-hti-practitioner.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "acc-hti-practitioner",
  "url" : "http://hl7.org.nz/fhir/StructureDefinition/acc-hti-practitioner",
  "version" : "0.4.0",
  "name" : "HtiPractitioner",
  "title" : "ACC HTI Practitioner",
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
  "description" : "A practitioner participating in the HTI pathway: referring provider, radiologist (service delivered provider) or report provider. ACC Provider ID and HPI CPN are both mandatory.",
  "copyright" : "ACC New Zealand 2026+; Licensed Under Creative Commons No Rights Reserved.",
  "fhirVersion" : "4.0.1",
  "mapping" : [{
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
    "identity" : "servd",
    "uri" : "http://www.omg.org/spec/ServD/1.0/",
    "name" : "ServD"
  },
  {
    "identity" : "w5",
    "uri" : "http://hl7.org/fhir/fivews",
    "name" : "FiveWs Pattern Mapping"
  }],
  "kind" : "resource",
  "abstract" : false,
  "type" : "Practitioner",
  "baseDefinition" : "http://hl7.org.nz/fhir/StructureDefinition/NzPractitioner",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "Practitioner",
      "path" : "Practitioner"
    },
    {
      "id" : "Practitioner.identifier",
      "path" : "Practitioner.identifier",
      "slicing" : {
        "discriminator" : [{
          "type" : "value",
          "path" : "system"
        }],
        "description" : "Slice by identifier system",
        "rules" : "open"
      },
      "min" : 2
    },
    {
      "id" : "Practitioner.identifier:accProviderId",
      "path" : "Practitioner.identifier",
      "sliceName" : "accProviderId",
      "short" : "ACC Provider ID (SC-009 / SC-035 / SC-040)",
      "min" : 1,
      "max" : "1"
    },
    {
      "id" : "Practitioner.identifier:accProviderId.system",
      "path" : "Practitioner.identifier.system",
      "min" : 1,
      "fixedUri" : "http://hl7.org.nz/fhir/NamingSystem/acc-provider-id"
    },
    {
      "id" : "Practitioner.identifier:accProviderId.value",
      "path" : "Practitioner.identifier.value",
      "min" : 1
    },
    {
      "id" : "Practitioner.identifier:hpiPersonId",
      "path" : "Practitioner.identifier",
      "sliceName" : "hpiPersonId",
      "short" : "HPI Common Person Number (CPN)",
      "min" : 1,
      "max" : "1"
    },
    {
      "id" : "Practitioner.identifier:hpiPersonId.system",
      "path" : "Practitioner.identifier.system",
      "min" : 1,
      "fixedUri" : "https://standards.digital.health.nz/ns/hpi-person-id"
    },
    {
      "id" : "Practitioner.identifier:hpiPersonId.value",
      "path" : "Practitioner.identifier.value",
      "min" : 1
    }]
  }
}

```
