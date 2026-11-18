# Referral Decision Date - New Zealand ACC High Tech Imaging (HTI) Implementation Guide v0.4.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Referral Decision Date**

## Extension: Referral Decision Date (Experimental) 

| | |
| :--- | :--- |
| *Official URL*:http://hl7.org.nz/fhir/StructureDefinition/acc-hti-referral-decision-date | *Version*:0.4.0 |
| Draft as of 2026-11-18 | *Computable Name*:HtiReferralDecisionDate |
| **Copyright/Legal**: ACC New Zealand 2026+; Licensed Under Creative Commons No Rights Reserved. | |

Date the supplier made a decision on the referral (SC-016).

**Context of Use**

This extension may be used on the following element(s):

* Element ID ServiceRequest

**Usage info**

**Usages:**

* Use this Extension: [ACC HTI ServiceRequest (base)](StructureDefinition-acc-hti-servicerequest.md)
* Examples for this Extension: [Bundle/hti-referral-decline](Bundle-hti-referral-decline.md), [Bundle/hti-report-completed](Bundle-hti-report-completed.md), [Bundle/hti-report-not-done](Bundle-hti-report-not-done.md) and [Bundle/hti-report-stopped](Bundle-hti-report-stopped.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/hl7.org.nz.fhir.ig.hti|current/StructureDefinition/StructureDefinition-acc-hti-referral-decision-date.json)

### Formal Views of Extension Content

 [Description of Profiles, Differentials, Snapshots, and how the XML and JSON presentations work](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](StructureDefinition-acc-hti-referral-decision-date.csv), [Excel](StructureDefinition-acc-hti-referral-decision-date.xlsx), [Schematron](StructureDefinition-acc-hti-referral-decision-date.sch) 

#### Constraints



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "acc-hti-referral-decision-date",
  "url" : "http://hl7.org.nz/fhir/StructureDefinition/acc-hti-referral-decision-date",
  "version" : "0.4.0",
  "name" : "HtiReferralDecisionDate",
  "title" : "Referral Decision Date",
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
  "description" : "Date the supplier made a decision on the referral (SC-016).",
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
      "short" : "Referral Decision Date",
      "definition" : "Date the supplier made a decision on the referral (SC-016)."
    },
    {
      "id" : "Extension.extension",
      "path" : "Extension.extension",
      "max" : "0"
    },
    {
      "id" : "Extension.url",
      "path" : "Extension.url",
      "fixedUri" : "http://hl7.org.nz/fhir/StructureDefinition/acc-hti-referral-decision-date"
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
        "source" : "http://hl7.org.nz/fhir/StructureDefinition/acc-hti-referral-decision-date"
      }]
    }]
  }
}

```
