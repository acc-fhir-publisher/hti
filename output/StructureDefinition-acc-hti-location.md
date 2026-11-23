# ACC HTI Facility - New Zealand ACC High Tech Imaging (HTI) Implementation Guide v0.4.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **ACC HTI Facility**

## Resource Profile: ACC HTI Facility ( Experimental ) 

| | |
| :--- | :--- |
| *Official URL*:http://hl7.org.nz/fhir/StructureDefinition/acc-hti-location | *Version*:0.4.0 |
| Draft as of 2026-11-18 | *Computable Name*:HtiLocation |
| **Copyright/Legal**: ACC New Zealand 2026+; Licensed Under Creative Commons No Rights Reserved. | |

 
The facility where the HTI procedure took place (or was to take place). ACC Facility ID and HPI Facility ID are both mandatory. 

**Usages:**

* Use this Profile: [ACC HTI Referral Decline Bundle](StructureDefinition-acc-hti-referral-decline-bundle.md) and [ACC HTI Report Bundle](StructureDefinition-acc-hti-report-bundle.md)
* Refer to this Profile: [ACC HTI ServiceRequest (base)](StructureDefinition-acc-hti-servicerequest.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/hl7.org.nz.fhir.ig.hti|current/StructureDefinition/StructureDefinition-acc-hti-location.json)

### Formal Views of Profile Content

 [Description of Profiles, Differentials, Snapshots and how the different presentations work](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](StructureDefinition-acc-hti-location.csv), [Excel](StructureDefinition-acc-hti-location.xlsx), [Schematron](StructureDefinition-acc-hti-location.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "acc-hti-location",
  "url" : "http://hl7.org.nz/fhir/StructureDefinition/acc-hti-location",
  "version" : "0.4.0",
  "name" : "HtiLocation",
  "title" : "ACC HTI Facility",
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
  "description" : "The facility where the HTI procedure took place (or was to take place). ACC Facility ID and HPI Facility ID are both mandatory.",
  "copyright" : "ACC New Zealand 2026+; Licensed Under Creative Commons No Rights Reserved.",
  "fhirVersion" : "4.0.1",
  "mapping" : [{
    "identity" : "rim",
    "uri" : "http://hl7.org/v3",
    "name" : "RIM Mapping"
  },
  {
    "identity" : "w5",
    "uri" : "http://hl7.org/fhir/fivews",
    "name" : "FiveWs Pattern Mapping"
  }],
  "kind" : "resource",
  "abstract" : false,
  "type" : "Location",
  "baseDefinition" : "http://hl7.org.nz/fhir/StructureDefinition/NzLocation",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "Location",
      "path" : "Location"
    },
    {
      "id" : "Location.identifier",
      "path" : "Location.identifier",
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
      "id" : "Location.identifier:accFacilityId",
      "path" : "Location.identifier",
      "sliceName" : "accFacilityId",
      "short" : "ACC Facility ID (SC-007)",
      "min" : 1,
      "max" : "1"
    },
    {
      "id" : "Location.identifier:accFacilityId.system",
      "path" : "Location.identifier.system",
      "min" : 1,
      "fixedUri" : "http://hl7.org.nz/fhir/NamingSystem/acc-facility-id"
    },
    {
      "id" : "Location.identifier:accFacilityId.value",
      "path" : "Location.identifier.value",
      "min" : 1
    },
    {
      "id" : "Location.identifier:hpiFacilityId",
      "path" : "Location.identifier",
      "sliceName" : "hpiFacilityId",
      "short" : "HPI Facility ID",
      "min" : 1,
      "max" : "1"
    },
    {
      "id" : "Location.identifier:hpiFacilityId.system",
      "path" : "Location.identifier.system",
      "min" : 1,
      "fixedUri" : "https://standards.digital.health.nz/ns/hpi-facility-id"
    },
    {
      "id" : "Location.identifier:hpiFacilityId.value",
      "path" : "Location.identifier.value",
      "min" : 1
    }]
  }
}

```
