# Service Variance Reason - New Zealand ACC High Tech Imaging (HTI) Implementation Guide v0.4.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Service Variance Reason**

## Extension: Service Variance Reason (Experimental) 

| | |
| :--- | :--- |
| *Official URL*:http://hl7.org.nz/fhir/StructureDefinition/acc-hti-service-variance-reason | *Version*:0.4.0 |
| Draft as of 2026-11-18 | *Computable Name*:HtiServiceVarianceReason |
| **Copyright/Legal**: ACC New Zealand 2026+; Licensed Under Creative Commons No Rights Reserved. | |

Coded reason for a difference between the delivered and requested procedures (SC-031). Conditionally mandatory when the delivered procedure differs from the requested procedure.

**Context of Use**

This extension may be used on the following element(s):

* Element ID Procedure

**Usage info**

**Usages:**

* Use this Extension: [ACC HTI Procedure](StructureDefinition-acc-hti-procedure.md)
* Examples for this Extension: [Bundle/hti-report-completed](Bundle-hti-report-completed.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/hl7.org.nz.fhir.ig.hti|current/StructureDefinition/StructureDefinition-acc-hti-service-variance-reason.json)

### Formal Views of Extension Content

 [Description of Profiles, Differentials, Snapshots, and how the XML and JSON presentations work](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](StructureDefinition-acc-hti-service-variance-reason.csv), [Excel](StructureDefinition-acc-hti-service-variance-reason.xlsx), [Schematron](StructureDefinition-acc-hti-service-variance-reason.sch) 

#### Terminology Bindings

#### Constraints



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "acc-hti-service-variance-reason",
  "url" : "http://hl7.org.nz/fhir/StructureDefinition/acc-hti-service-variance-reason",
  "version" : "0.4.0",
  "name" : "HtiServiceVarianceReason",
  "title" : "Service Variance Reason",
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
  "description" : "Coded reason for a difference between the delivered and requested procedures (SC-031). Conditionally mandatory when the delivered procedure differs from the requested procedure.",
  "copyright" : "ACC New Zealand 2026+; Licensed Under Creative Commons No Rights Reserved.",
  "fhirVersion" : "4.0.1",
  "mapping" : [{
    "identity" : "rim",
    "uri" : "http://hl7.org/v3",
    "name" : "RIM Mapping"
  }],
  "kind" : "complex-type",
  "abstract" : false,
  "context" : [{
    "type" : "element",
    "expression" : "Procedure"
  }],
  "type" : "Extension",
  "baseDefinition" : "http://hl7.org/fhir/StructureDefinition/Extension",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "Extension",
      "path" : "Extension",
      "short" : "Service Variance Reason",
      "definition" : "Coded reason for a difference between the delivered and requested procedures (SC-031). Conditionally mandatory when the delivered procedure differs from the requested procedure."
    },
    {
      "id" : "Extension.extension",
      "path" : "Extension.extension",
      "max" : "0"
    },
    {
      "id" : "Extension.url",
      "path" : "Extension.url",
      "fixedUri" : "http://hl7.org.nz/fhir/StructureDefinition/acc-hti-service-variance-reason"
    },
    {
      "id" : "Extension.value[x]",
      "path" : "Extension.value[x]",
      "min" : 1,
      "type" : [{
        "code" : "CodeableConcept"
      }],
      "binding" : {
        "strength" : "required",
        "valueSet" : "http://hl7.org.nz/fhir/ValueSet/acc-hti-service-variance-reason"
      }
    },
    {
      "id" : "Extension.value[x].coding",
      "path" : "Extension.value[x].coding",
      "min" : 1,
      "max" : "1"
    }]
  }
}

```
