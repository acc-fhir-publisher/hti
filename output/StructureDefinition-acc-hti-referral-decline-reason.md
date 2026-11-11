# Referral Decline Reason - New Zealand ACC High Tech Imaging (HTI) Implementation Guide v0.3.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Referral Decline Reason**

## Extension: Referral Decline Reason (Experimental) 

| | |
| :--- | :--- |
| *Official URL*:http://hl7.org.nz/fhir/StructureDefinition/acc-hti-referral-decline-reason | *Version*:0.3.0 |
| Draft as of 2026-11-11 | *Computable Name*:HtiReferralDeclineReason |
| **Copyright/Legal**: ACC New Zealand 2026+; Licensed Under Creative Commons No Rights Reserved. | |

Coded reason the supplier declined the referral (SC-018).

**Context of Use**

This extension may be used on the following element(s):

* Element ID ServiceRequest

**Usage info**

**Usages:**

* Use this Extension: [ACC HTI ServiceRequest - Referral Decline](StructureDefinition-acc-hti-servicerequest-decline.md)
* Examples for this Extension: [Bundle/hti-referral-decline](Bundle-hti-referral-decline.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/hl7.org.nz.fhir.ig.hti|current/StructureDefinition/StructureDefinition-acc-hti-referral-decline-reason.json)

### Formal Views of Extension Content

 [Description of Profiles, Differentials, Snapshots, and how the XML and JSON presentations work](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](StructureDefinition-acc-hti-referral-decline-reason.csv), [Excel](StructureDefinition-acc-hti-referral-decline-reason.xlsx), [Schematron](StructureDefinition-acc-hti-referral-decline-reason.sch) 

#### Terminology Bindings

#### Constraints



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "acc-hti-referral-decline-reason",
  "url" : "http://hl7.org.nz/fhir/StructureDefinition/acc-hti-referral-decline-reason",
  "version" : "0.3.0",
  "name" : "HtiReferralDeclineReason",
  "title" : "Referral Decline Reason",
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
  "description" : "Coded reason the supplier declined the referral (SC-018).",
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
      "short" : "Referral Decline Reason",
      "definition" : "Coded reason the supplier declined the referral (SC-018)."
    },
    {
      "id" : "Extension.extension",
      "path" : "Extension.extension",
      "max" : "0"
    },
    {
      "id" : "Extension.url",
      "path" : "Extension.url",
      "fixedUri" : "http://hl7.org.nz/fhir/StructureDefinition/acc-hti-referral-decline-reason"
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
        "valueSet" : "http://hl7.org.nz/fhir/ValueSet/acc-hti-referral-decline-reason"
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
