# Adverse Event Type - New Zealand ACC High Tech Imaging (HTI) Implementation Guide v0.4.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Adverse Event Type**

## Extension: Adverse Event Type (Experimental) 

| | |
| :--- | :--- |
| *Official URL*:http://hl7.org.nz/fhir/StructureDefinition/acc-hti-adverse-event-type | *Version*:0.4.0 |
| Draft as of 2026-11-18 | *Computable Name*:HtiAdverseEventType |
| **Copyright/Legal**: ACC New Zealand 2026+; Licensed Under Creative Commons No Rights Reserved. | |

Free-text description of a self-identified adverse event (FHIR Alignment v0.4.0 s4.2).

**Context of Use**

This extension may be used on the following element(s):

* Element ID Procedure

**Usage info**

**Usages:**

* Use this Extension: [ACC HTI Procedure](StructureDefinition-acc-hti-procedure.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/hl7.org.nz.fhir.ig.hti|current/StructureDefinition/StructureDefinition-acc-hti-adverse-event-type.json)

### Formal Views of Extension Content

 [Description of Profiles, Differentials, Snapshots, and how the XML and JSON presentations work](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](StructureDefinition-acc-hti-adverse-event-type.csv), [Excel](StructureDefinition-acc-hti-adverse-event-type.xlsx), [Schematron](StructureDefinition-acc-hti-adverse-event-type.sch) 

#### Constraints



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "acc-hti-adverse-event-type",
  "url" : "http://hl7.org.nz/fhir/StructureDefinition/acc-hti-adverse-event-type",
  "version" : "0.4.0",
  "name" : "HtiAdverseEventType",
  "title" : "Adverse Event Type",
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
  "description" : "Free-text description of a self-identified adverse event (FHIR Alignment v0.4.0 s4.2).",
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
      "short" : "Adverse Event Type",
      "definition" : "Free-text description of a self-identified adverse event (FHIR Alignment v0.4.0 s4.2)."
    },
    {
      "id" : "Extension.extension",
      "path" : "Extension.extension",
      "max" : "0"
    },
    {
      "id" : "Extension.url",
      "path" : "Extension.url",
      "fixedUri" : "http://hl7.org.nz/fhir/StructureDefinition/acc-hti-adverse-event-type"
    },
    {
      "id" : "Extension.value[x]",
      "path" : "Extension.value[x]",
      "min" : 1,
      "type" : [{
        "code" : "string"
      }],
      "constraint" : [{
        "key" : "hti-text-max-1000",
        "severity" : "error",
        "human" : "Free-text values must be no more than 1000 characters.",
        "expression" : "$this.length() <= 1000",
        "source" : "http://hl7.org.nz/fhir/StructureDefinition/acc-hti-adverse-event-type"
      }]
    }]
  }
}

```
