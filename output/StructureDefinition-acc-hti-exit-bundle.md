# ACC HTI Exit Bundle - New Zealand ACC High Tech Imaging (HTI) Implementation Guide v0.2.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **ACC HTI Exit Bundle**

## Resource Profile: ACC HTI Exit Bundle ( Experimental ) 

| | |
| :--- | :--- |
| *Official URL*:http://hl7.org.nz/fhir/StructureDefinition/acc-hti-exit-bundle | *Version*:0.2.0 |
| Draft as of 2026-11-11 | *Computable Name*:HtiExitBundle |
| **Copyright/Legal**: ACC New Zealand 2026+; Licensed Under Creative Commons No Rights Reserved. | |

 
Submitted when the supplier involvement in an HTI pathway has concluded: completed, stopped or not-done imaging services. Amendments and corrections re-use this bundle. 

**Usages:**

* Examples for this Profile: [Bundle/hti-exit-completed](Bundle-hti-exit-completed.md), [Bundle/hti-exit-not-done](Bundle-hti-exit-not-done.md) and [Bundle/hti-exit-stopped](Bundle-hti-exit-stopped.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/hl7.org.nz.fhir.ig.hti|current/StructureDefinition/StructureDefinition-acc-hti-exit-bundle.json)

### Formal Views of Profile Content

 [Description of Profiles, Differentials, Snapshots and how the different presentations work](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](StructureDefinition-acc-hti-exit-bundle.csv), [Excel](StructureDefinition-acc-hti-exit-bundle.xlsx), [Schematron](StructureDefinition-acc-hti-exit-bundle.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "acc-hti-exit-bundle",
  "url" : "http://hl7.org.nz/fhir/StructureDefinition/acc-hti-exit-bundle",
  "version" : "0.2.0",
  "name" : "HtiExitBundle",
  "title" : "ACC HTI Exit Bundle",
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
  "description" : "Submitted when the supplier involvement in an HTI pathway has concluded: completed, stopped or not-done imaging services. Amendments and corrections re-use this bundle.",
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
    "identity" : "cda",
    "uri" : "http://hl7.org/v3/cda",
    "name" : "CDA (R2)"
  },
  {
    "identity" : "w5",
    "uri" : "http://hl7.org/fhir/fivews",
    "name" : "FiveWs Pattern Mapping"
  }],
  "kind" : "resource",
  "abstract" : false,
  "type" : "Bundle",
  "baseDefinition" : "http://hl7.org/fhir/StructureDefinition/Bundle",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "Bundle",
      "path" : "Bundle",
      "constraint" : [{
        "key" : "hti-exit-1",
        "severity" : "error",
        "human" : "A DiagnosticReport must be present unless Procedure.status is 'not-done', in which case it must be absent.",
        "expression" : "entry.resource.ofType(Procedure).where(status = 'not-done').exists() = entry.resource.ofType(DiagnosticReport).empty()",
        "source" : "http://hl7.org.nz/fhir/StructureDefinition/acc-hti-exit-bundle"
      },
      {
        "key" : "hti-exit-2",
        "severity" : "error",
        "human" : "A service variance reason is required when the delivered procedure code differs from the requested procedure code.",
        "expression" : "(entry.resource.ofType(Procedure).code.coding.where(system='http://snomed.info/sct').code = entry.resource.ofType(ServiceRequest).code.coding.where(system='http://snomed.info/sct').code) or entry.resource.ofType(Procedure).extension('http://hl7.org.nz/fhir/StructureDefinition/acc-hti-service-variance-reason').exists()",
        "source" : "http://hl7.org.nz/fhir/StructureDefinition/acc-hti-exit-bundle"
      }]
    },
    {
      "id" : "Bundle.type",
      "path" : "Bundle.type",
      "fixedCode" : "collection"
    },
    {
      "id" : "Bundle.entry",
      "path" : "Bundle.entry",
      "slicing" : {
        "discriminator" : [{
          "type" : "profile",
          "path" : "resource"
        }],
        "description" : "Slice by resource profile",
        "rules" : "closed"
      },
      "min" : 6
    },
    {
      "id" : "Bundle.entry.fullUrl",
      "path" : "Bundle.entry.fullUrl",
      "min" : 1
    },
    {
      "id" : "Bundle.entry.resource",
      "path" : "Bundle.entry.resource",
      "min" : 1
    },
    {
      "id" : "Bundle.entry.search",
      "path" : "Bundle.entry.search",
      "max" : "0"
    },
    {
      "id" : "Bundle.entry.request",
      "path" : "Bundle.entry.request",
      "max" : "0"
    },
    {
      "id" : "Bundle.entry.response",
      "path" : "Bundle.entry.response",
      "max" : "0"
    },
    {
      "id" : "Bundle.entry:serviceRequest",
      "path" : "Bundle.entry",
      "sliceName" : "serviceRequest",
      "min" : 1,
      "max" : "1"
    },
    {
      "id" : "Bundle.entry:serviceRequest.resource",
      "path" : "Bundle.entry.resource",
      "type" : [{
        "code" : "ServiceRequest",
        "profile" : ["http://hl7.org.nz/fhir/StructureDefinition/acc-hti-servicerequest-exit"]
      }]
    },
    {
      "id" : "Bundle.entry:procedure",
      "path" : "Bundle.entry",
      "sliceName" : "procedure",
      "min" : 1,
      "max" : "1"
    },
    {
      "id" : "Bundle.entry:procedure.resource",
      "path" : "Bundle.entry.resource",
      "type" : [{
        "code" : "Procedure",
        "profile" : ["http://hl7.org.nz/fhir/StructureDefinition/acc-hti-procedure"]
      }]
    },
    {
      "id" : "Bundle.entry:diagnosticReport",
      "path" : "Bundle.entry",
      "sliceName" : "diagnosticReport",
      "min" : 0,
      "max" : "1"
    },
    {
      "id" : "Bundle.entry:diagnosticReport.resource",
      "path" : "Bundle.entry.resource",
      "type" : [{
        "code" : "DiagnosticReport",
        "profile" : ["http://hl7.org.nz/fhir/StructureDefinition/acc-hti-diagnosticreport"]
      }]
    },
    {
      "id" : "Bundle.entry:patient",
      "path" : "Bundle.entry",
      "sliceName" : "patient",
      "min" : 1,
      "max" : "1"
    },
    {
      "id" : "Bundle.entry:patient.resource",
      "path" : "Bundle.entry.resource",
      "type" : [{
        "code" : "Patient",
        "profile" : ["http://hl7.org.nz/fhir/StructureDefinition/acc-hti-patient"]
      }]
    },
    {
      "id" : "Bundle.entry:organization",
      "path" : "Bundle.entry",
      "sliceName" : "organization",
      "min" : 1,
      "max" : "1"
    },
    {
      "id" : "Bundle.entry:organization.resource",
      "path" : "Bundle.entry.resource",
      "type" : [{
        "code" : "Organization",
        "profile" : ["http://hl7.org.nz/fhir/StructureDefinition/acc-hti-organization"]
      }]
    },
    {
      "id" : "Bundle.entry:practitioner",
      "path" : "Bundle.entry",
      "sliceName" : "practitioner",
      "min" : 1,
      "max" : "*"
    },
    {
      "id" : "Bundle.entry:practitioner.resource",
      "path" : "Bundle.entry.resource",
      "type" : [{
        "code" : "Practitioner",
        "profile" : ["http://hl7.org.nz/fhir/StructureDefinition/acc-hti-practitioner"]
      }]
    },
    {
      "id" : "Bundle.entry:location",
      "path" : "Bundle.entry",
      "sliceName" : "location",
      "min" : 1,
      "max" : "1"
    },
    {
      "id" : "Bundle.entry:location.resource",
      "path" : "Bundle.entry.resource",
      "type" : [{
        "code" : "Location",
        "profile" : ["http://hl7.org.nz/fhir/StructureDefinition/acc-hti-location"]
      }]
    }]
  }
}

```
