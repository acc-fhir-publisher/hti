# ACC HTI DiagnosticReport - New Zealand ACC High Tech Imaging (HTI) Implementation Guide v0.2.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **ACC HTI DiagnosticReport**

## Resource Profile: ACC HTI DiagnosticReport ( Experimental ) 

| | |
| :--- | :--- |
| *Official URL*:http://hl7.org.nz/fhir/StructureDefinition/acc-hti-diagnosticreport | *Version*:0.2.0 |
| Draft as of 2026-11-11 | *Computable Name*:HtiDiagnosticReport |
| **Copyright/Legal**: ACC New Zealand 2026+; Licensed Under Creative Commons No Rights Reserved. | |

 
Metadata and key content of the radiology report produced for the HTI procedure. The PDF report itself is out of scope. 

**Usages:**

* Use this Profile: [ACC HTI Exit Bundle](StructureDefinition-acc-hti-exit-bundle.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/hl7.org.nz.fhir.ig.hti|current/StructureDefinition/StructureDefinition-acc-hti-diagnosticreport.json)

### Formal Views of Profile Content

 [Description of Profiles, Differentials, Snapshots and how the different presentations work](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](StructureDefinition-acc-hti-diagnosticreport.csv), [Excel](StructureDefinition-acc-hti-diagnosticreport.xlsx), [Schematron](StructureDefinition-acc-hti-diagnosticreport.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "acc-hti-diagnosticreport",
  "url" : "http://hl7.org.nz/fhir/StructureDefinition/acc-hti-diagnosticreport",
  "version" : "0.2.0",
  "name" : "HtiDiagnosticReport",
  "title" : "ACC HTI DiagnosticReport",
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
  "description" : "Metadata and key content of the radiology report produced for the HTI procedure. The PDF report itself is out of scope.",
  "copyright" : "ACC New Zealand 2026+; Licensed Under Creative Commons No Rights Reserved.",
  "fhirVersion" : "4.0.1",
  "mapping" : [{
    "identity" : "workflow",
    "uri" : "http://hl7.org/fhir/workflow",
    "name" : "Workflow Pattern"
  },
  {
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
    "identity" : "w5",
    "uri" : "http://hl7.org/fhir/fivews",
    "name" : "FiveWs Pattern Mapping"
  }],
  "kind" : "resource",
  "abstract" : false,
  "type" : "DiagnosticReport",
  "baseDefinition" : "http://hl7.org/fhir/StructureDefinition/DiagnosticReport",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "DiagnosticReport",
      "path" : "DiagnosticReport"
    },
    {
      "id" : "DiagnosticReport.extension",
      "path" : "DiagnosticReport.extension",
      "slicing" : {
        "discriminator" : [{
          "type" : "value",
          "path" : "url"
        }],
        "ordered" : false,
        "rules" : "open"
      },
      "min" : 2
    },
    {
      "id" : "DiagnosticReport.extension:imagingTechnique",
      "path" : "DiagnosticReport.extension",
      "sliceName" : "imagingTechnique",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "Extension",
        "profile" : ["http://hl7.org.nz/fhir/StructureDefinition/acc-hti-imaging-technique"]
      }]
    },
    {
      "id" : "DiagnosticReport.extension:reportFindings",
      "path" : "DiagnosticReport.extension",
      "sliceName" : "reportFindings",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "Extension",
        "profile" : ["http://hl7.org.nz/fhir/StructureDefinition/acc-hti-report-findings"]
      }]
    },
    {
      "id" : "DiagnosticReport.extension:reportComparison",
      "path" : "DiagnosticReport.extension",
      "sliceName" : "reportComparison",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Extension",
        "profile" : ["http://hl7.org.nz/fhir/StructureDefinition/acc-hti-report-comparison"]
      }]
    },
    {
      "id" : "DiagnosticReport.extension:reportDelayReason",
      "path" : "DiagnosticReport.extension",
      "sliceName" : "reportDelayReason",
      "comment" : "Optional. Suppliers should provide it when the report is received by ACC more than 5 business days after the service delivered date; the ACC API does not enforce this (Data Points SC-039).",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Extension",
        "profile" : ["http://hl7.org.nz/fhir/StructureDefinition/acc-hti-report-delay-reason"]
      }]
    },
    {
      "id" : "DiagnosticReport.basedOn",
      "path" : "DiagnosticReport.basedOn",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://hl7.org.nz/fhir/StructureDefinition/acc-hti-servicerequest-exit"]
      }]
    },
    {
      "id" : "DiagnosticReport.code",
      "path" : "DiagnosticReport.code",
      "binding" : {
        "strength" : "required",
        "valueSet" : "http://hl7.org.nz/fhir/ValueSet/acc-hti-report-type"
      }
    },
    {
      "id" : "DiagnosticReport.code.coding",
      "path" : "DiagnosticReport.code.coding",
      "min" : 1,
      "max" : "1",
      "patternCoding" : {
        "system" : "http://hl7.org.nz/fhir/CodeSystem/acc-hti-report-type",
        "code" : "hti-report"
      }
    },
    {
      "id" : "DiagnosticReport.subject",
      "path" : "DiagnosticReport.subject",
      "min" : 1,
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://hl7.org.nz/fhir/StructureDefinition/acc-hti-patient"]
      }]
    },
    {
      "id" : "DiagnosticReport.issued",
      "path" : "DiagnosticReport.issued",
      "short" : "Report completed date (SC-037)",
      "min" : 1
    },
    {
      "id" : "DiagnosticReport.resultsInterpreter",
      "path" : "DiagnosticReport.resultsInterpreter",
      "short" : "Report provider (SC-040)",
      "min" : 1,
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://hl7.org.nz/fhir/StructureDefinition/acc-hti-practitioner"]
      }]
    },
    {
      "id" : "DiagnosticReport.conclusion",
      "path" : "DiagnosticReport.conclusion",
      "short" : "Interpretation / comment / other (SC-046)",
      "min" : 1
    }]
  }
}

```
