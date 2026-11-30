# ACC HTI Patient - New Zealand ACC High Tech Imaging (HTI) Implementation Guide v0.4.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **ACC HTI Patient**

## Resource Profile: ACC HTI Patient ( Experimental ) 

| | |
| :--- | :--- |
| *Official URL*:http://hl7.org.nz/fhir/StructureDefinition/acc-hti-patient | *Version*:0.4.0 |
| Draft as of 2026-11-18 | *Computable Name*:HtiPatient |
| **Copyright/Legal**: ACC New Zealand 2026+; Licensed Under Creative Commons No Rights Reserved. | |

 
The client receiving, or intended to receive, the HTI service. Provides NHI and/or date of birth for client and claim matching. 

**Usages:**

* Use this Profile: [ACC HTI Referral Decline Bundle](StructureDefinition-acc-hti-referral-decline-bundle.md) and [ACC HTI Report Bundle](StructureDefinition-acc-hti-report-bundle.md)
* Refer to this Profile: [ACC HTI DiagnosticReport](StructureDefinition-acc-hti-diagnosticreport.md), [ACC HTI Procedure](StructureDefinition-acc-hti-procedure.md) and [ACC HTI ServiceRequest (base)](StructureDefinition-acc-hti-servicerequest.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/hl7.org.nz.fhir.ig.hti|current/StructureDefinition/StructureDefinition-acc-hti-patient.json)

### Formal Views of Profile Content

 [Description of Profiles, Differentials, Snapshots and how the different presentations work](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](StructureDefinition-acc-hti-patient.csv), [Excel](StructureDefinition-acc-hti-patient.xlsx), [Schematron](StructureDefinition-acc-hti-patient.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "acc-hti-patient",
  "url" : "http://hl7.org.nz/fhir/StructureDefinition/acc-hti-patient",
  "version" : "0.4.0",
  "name" : "HtiPatient",
  "title" : "ACC HTI Patient",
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
  "description" : "The client receiving, or intended to receive, the HTI service. Provides NHI and/or date of birth for client and claim matching.",
  "copyright" : "ACC New Zealand 2026+; Licensed Under Creative Commons No Rights Reserved.",
  "fhirVersion" : "4.0.1",
  "mapping" : [{
    "identity" : "rim",
    "uri" : "http://hl7.org/v3",
    "name" : "RIM Mapping"
  },
  {
    "identity" : "cda",
    "uri" : "http://hl7.org/v3/cda",
    "name" : "CDA (R2)"
  },
  {
    "identity" : "w5",
    "uri" : "http://hl7.org/fhir/fivews",
    "name" : "FiveWs Pattern Mapping"
  },
  {
    "identity" : "v2",
    "uri" : "http://hl7.org/v2",
    "name" : "HL7 v2 Mapping"
  },
  {
    "identity" : "loinc",
    "uri" : "http://loinc.org",
    "name" : "LOINC code for the element"
  }],
  "kind" : "resource",
  "abstract" : false,
  "type" : "Patient",
  "baseDefinition" : "http://hl7.org.nz/fhir/StructureDefinition/NhiPatient",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "Patient",
      "path" : "Patient"
    },
    {
      "id" : "Patient.identifier:NHI",
      "path" : "Patient.identifier",
      "sliceName" : "NHI",
      "short" : "Client NHI (SC-004)",
      "max" : "1"
    },
    {
      "id" : "Patient.name",
      "path" : "Patient.name",
      "short" : "Client preferred name (NHI marks it with the preferred extension rather than use = official)",
      "min" : 1,
      "max" : "1"
    },
    {
      "id" : "Patient.name.extension:preferred",
      "path" : "Patient.name.extension",
      "sliceName" : "preferred"
    },
    {
      "id" : "Patient.name.extension:preferred.value[x]",
      "path" : "Patient.name.extension.value[x]",
      "patternBoolean" : true
    },
    {
      "id" : "Patient.name.family",
      "path" : "Patient.name.family",
      "min" : 1
    },
    {
      "id" : "Patient.name.given",
      "path" : "Patient.name.given",
      "min" : 1
    },
    {
      "id" : "Patient.birthDate",
      "path" : "Patient.birthDate",
      "short" : "Client date of birth (SC-003)",
      "min" : 1,
      "constraint" : [{
        "key" : "hti-date-not-in-future",
        "severity" : "error",
        "human" : "Date must not be in the future.",
        "expression" : "$this <= today()",
        "source" : "http://hl7.org.nz/fhir/StructureDefinition/acc-hti-patient"
      }]
    }]
  }
}

```
