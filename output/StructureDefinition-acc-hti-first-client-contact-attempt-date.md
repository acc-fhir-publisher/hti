# First Client Contact Attempt Date - New Zealand ACC High Tech Imaging (HTI) Implementation Guide v0.3.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **First Client Contact Attempt Date**

## Extension: First Client Contact Attempt Date (Experimental) 

| | |
| :--- | :--- |
| *Official URL*:http://hl7.org.nz/fhir/StructureDefinition/acc-hti-first-client-contact-attempt-date | *Version*:0.3.0 |
| Draft as of 2026-11-11 | *Computable Name*:HtiFirstClientContactAttemptDate |
| **Copyright/Legal**: ACC New Zealand 2026+; Licensed Under Creative Commons No Rights Reserved. | |

Date the supplier first attempted to contact the client (SC-015). Required when the decline reason is client-not-contactable.

**Context of Use**

This extension may be used on the following element(s):

* Element ID ServiceRequest

**Usage info**

**Usages:**

* Use this Extension: [ACC HTI ServiceRequest - Referral Decline](StructureDefinition-acc-hti-servicerequest-decline.md)
* Examples for this Extension: [Bundle/hti-referral-decline](Bundle-hti-referral-decline.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/hl7.org.nz.fhir.ig.hti|current/StructureDefinition/StructureDefinition-acc-hti-first-client-contact-attempt-date.json)

### Formal Views of Extension Content

 [Description of Profiles, Differentials, Snapshots, and how the XML and JSON presentations work](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](StructureDefinition-acc-hti-first-client-contact-attempt-date.csv), [Excel](StructureDefinition-acc-hti-first-client-contact-attempt-date.xlsx), [Schematron](StructureDefinition-acc-hti-first-client-contact-attempt-date.sch) 

#### Constraints



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "acc-hti-first-client-contact-attempt-date",
  "url" : "http://hl7.org.nz/fhir/StructureDefinition/acc-hti-first-client-contact-attempt-date",
  "version" : "0.3.0",
  "name" : "HtiFirstClientContactAttemptDate",
  "title" : "First Client Contact Attempt Date",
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
  "description" : "Date the supplier first attempted to contact the client (SC-015). Required when the decline reason is client-not-contactable.",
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
    "expression" : "ServiceRequest"
  }],
  "type" : "Extension",
  "baseDefinition" : "http://hl7.org/fhir/StructureDefinition/Extension",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "Extension",
      "path" : "Extension",
      "short" : "First Client Contact Attempt Date",
      "definition" : "Date the supplier first attempted to contact the client (SC-015). Required when the decline reason is client-not-contactable."
    },
    {
      "id" : "Extension.extension",
      "path" : "Extension.extension",
      "max" : "0"
    },
    {
      "id" : "Extension.url",
      "path" : "Extension.url",
      "fixedUri" : "http://hl7.org.nz/fhir/StructureDefinition/acc-hti-first-client-contact-attempt-date"
    },
    {
      "id" : "Extension.value[x]",
      "path" : "Extension.value[x]",
      "min" : 1,
      "type" : [{
        "code" : "date"
      }],
      "constraint" : [{
        "key" : "hti-date-not-in-future",
        "severity" : "error",
        "human" : "Date must not be in the future.",
        "expression" : "$this <= today()",
        "source" : "http://hl7.org.nz/fhir/StructureDefinition/acc-hti-first-client-contact-attempt-date"
      }]
    }]
  }
}

```
