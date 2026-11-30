# ACC Facility ID - New Zealand ACC High Tech Imaging (HTI) Implementation Guide v0.4.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **ACC Facility ID**

## NamingSystem: ACC Facility ID 

| | |
| :--- | :--- |
| *Official URL*:http://hl7.org.nz/fhir/NamingSystem/acc-facility-id | *Version*:0.4.0 |
| Draft as of 2026-11-18 | *Computable Name*:AccFacilityId |

 
ACC-assigned identifier for a supplier facility (location). 



## Resource Content

```json
{
  "resourceType" : "NamingSystem",
  "id" : "acc-facility-id",
  "extension" : [{
    "url" : "http://hl7.org/fhir/5.0/StructureDefinition/extension-NamingSystem.url",
    "valueUri" : "http://hl7.org.nz/fhir/NamingSystem/acc-facility-id"
  },
  {
    "url" : "http://hl7.org/fhir/5.0/StructureDefinition/extension-NamingSystem.version",
    "valueString" : "0.4.0"
  }],
  "name" : "AccFacilityId",
  "status" : "draft",
  "kind" : "identifier",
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
  "responsible" : "ACC New Zealand",
  "description" : "ACC-assigned identifier for a supplier facility (location).",
  "usage" : "Defined by the ACC HTI IG (FHIR Alignment v0.4.0 leaves identifier systems to the IG).",
  "uniqueId" : [{
    "type" : "uri",
    "value" : "http://hl7.org.nz/fhir/NamingSystem/acc-facility-id",
    "preferred" : true
  }]
}

```
