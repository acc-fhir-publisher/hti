# ACC HTI Supplier Organization - New Zealand ACC High Tech Imaging (HTI) Implementation Guide v0.4.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **ACC HTI Supplier Organization**

## Resource Profile: ACC HTI Supplier Organization ( Experimental ) 

| | |
| :--- | :--- |
| *Official URL*:http://hl7.org.nz/fhir/StructureDefinition/acc-hti-organization | *Version*:0.4.0 |
| Draft as of 2026-11-18 | *Computable Name*:HtiOrganization |
| **Copyright/Legal**: ACC New Zealand 2026+; Licensed Under Creative Commons No Rights Reserved. | |

 
The contracted HTI supplier. ACC Vendor ID and HPI Organisation ID are both mandatory. 

**Usages:**

* Use this Profile: [ACC HTI Referral Decline Bundle](StructureDefinition-acc-hti-referral-decline-bundle.md) and [ACC HTI Report Bundle](StructureDefinition-acc-hti-report-bundle.md)
* Refer to this Profile: [ACC HTI ServiceRequest (base)](StructureDefinition-acc-hti-servicerequest.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/hl7.org.nz.fhir.ig.hti|current/StructureDefinition/StructureDefinition-acc-hti-organization.json)

### Formal Views of Profile Content

 [Description of Profiles, Differentials, Snapshots and how the different presentations work](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](StructureDefinition-acc-hti-organization.csv), [Excel](StructureDefinition-acc-hti-organization.xlsx), [Schematron](StructureDefinition-acc-hti-organization.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "acc-hti-organization",
  "url" : "http://hl7.org.nz/fhir/StructureDefinition/acc-hti-organization",
  "version" : "0.4.0",
  "name" : "HtiOrganization",
  "title" : "ACC HTI Supplier Organization",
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
  "description" : "The contracted HTI supplier. ACC Vendor ID and HPI Organisation ID are both mandatory.",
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
  "type" : "Organization",
  "baseDefinition" : "http://hl7.org.nz/fhir/StructureDefinition/NzOrganization",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "Organization",
      "path" : "Organization"
    },
    {
      "id" : "Organization.identifier",
      "path" : "Organization.identifier",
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
      "id" : "Organization.identifier:accVendorId",
      "path" : "Organization.identifier",
      "sliceName" : "accVendorId",
      "short" : "ACC Vendor ID (SC-005)",
      "min" : 1,
      "max" : "1"
    },
    {
      "id" : "Organization.identifier:accVendorId.system",
      "path" : "Organization.identifier.system",
      "min" : 1,
      "fixedUri" : "http://hl7.org.nz/fhir/NamingSystem/acc-vendor-id"
    },
    {
      "id" : "Organization.identifier:accVendorId.value",
      "path" : "Organization.identifier.value",
      "min" : 1
    },
    {
      "id" : "Organization.identifier:hpiOrganisationId",
      "path" : "Organization.identifier",
      "sliceName" : "hpiOrganisationId",
      "short" : "HPI Organisation ID",
      "min" : 1,
      "max" : "1"
    },
    {
      "id" : "Organization.identifier:hpiOrganisationId.system",
      "path" : "Organization.identifier.system",
      "min" : 1,
      "fixedUri" : "https://standards.digital.health.nz/ns/hpi-organisation-id"
    },
    {
      "id" : "Organization.identifier:hpiOrganisationId.value",
      "path" : "Organization.identifier.value",
      "min" : 1
    }]
  }
}

```
