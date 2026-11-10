# Referral Decline Reason - Other - New Zealand ACC High Tech Imaging (HTI) Implementation Guide v0.2.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Referral Decline Reason - Other**

## Extension: Referral Decline Reason - Other (Experimental) 

| | |
| :--- | :--- |
| *Official URL*:http://hl7.org.nz/fhir/StructureDefinition/acc-hti-referral-decline-reason-other | *Version*:0.2.0 |
| Draft as of 2026-11-11 | *Computable Name*:HtiReferralDeclineReasonOther |
| **Copyright/Legal**: ACC New Zealand 2026+; Licensed Under Creative Commons No Rights Reserved. | |

Free-text decline reason when the coded reason is other (SC-019). Not in FHIR Alignment v0.1; retained because Data Points v041126 (EOS API Perspective) still requires it - see Open Issues.

**Context of Use**

This extension may be used on the following element(s):

* Element ID ServiceRequest

**Usage info**

**Usages:**

* Use this Extension: [ACC HTI ServiceRequest - Referral Decline](StructureDefinition-acc-hti-servicerequest-decline.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/hl7.org.nz.fhir.ig.hti|current/StructureDefinition/StructureDefinition-acc-hti-referral-decline-reason-other.json)

### Formal Views of Extension Content

 [Description of Profiles, Differentials, Snapshots, and how the XML and JSON presentations work](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](StructureDefinition-acc-hti-referral-decline-reason-other.csv), [Excel](StructureDefinition-acc-hti-referral-decline-reason-other.xlsx), [Schematron](StructureDefinition-acc-hti-referral-decline-reason-other.sch) 

#### Constraints



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "acc-hti-referral-decline-reason-other",
  "url" : "http://hl7.org.nz/fhir/StructureDefinition/acc-hti-referral-decline-reason-other",
  "version" : "0.2.0",
  "name" : "HtiReferralDeclineReasonOther",
  "title" : "Referral Decline Reason - Other",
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
  "description" : "Free-text decline reason when the coded reason is other (SC-019). Not in FHIR Alignment v0.1; retained because Data Points v041126 (EOS API Perspective) still requires it - see Open Issues.",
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
      "short" : "Referral Decline Reason - Other",
      "definition" : "Free-text decline reason when the coded reason is other (SC-019). Not in FHIR Alignment v0.1; retained because Data Points v041126 (EOS API Perspective) still requires it - see Open Issues."
    },
    {
      "id" : "Extension.extension",
      "path" : "Extension.extension",
      "max" : "0"
    },
    {
      "id" : "Extension.url",
      "path" : "Extension.url",
      "fixedUri" : "http://hl7.org.nz/fhir/StructureDefinition/acc-hti-referral-decline-reason-other"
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
        "source" : "http://hl7.org.nz/fhir/StructureDefinition/acc-hti-referral-decline-reason-other"
      }]
    }]
  }
}

```
