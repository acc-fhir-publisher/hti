# Report Findings - New Zealand ACC High Tech Imaging (HTI) Implementation Guide v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Report Findings**

## Extension: Report Findings (Experimental) 

| | |
| :--- | :--- |
| *Official URL*:http://hl7.org.nz/fhir/StructureDefinition/acc-hti-report-findings | *Version*:0.1.0 |
| Draft as of 2026-10-16 | *Computable Name*:HtiReportFindings |
| **Copyright/Legal**: ACC New Zealand 2026+; Licensed Under Creative Commons No Rights Reserved. | |

Body of the report describing what the radiologist observed (SC-045).

**Context of Use**

This extension may be used on the following element(s):

* Element ID DiagnosticReport

**Usage info**

**Usages:**

* Use this Extension: [ACC HTI DiagnosticReport](StructureDefinition-acc-hti-diagnosticreport.md)
* Examples for this Extension: [Bundle/hti-exit-completed](Bundle-hti-exit-completed.md) and [Bundle/hti-exit-stopped](Bundle-hti-exit-stopped.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/hl7.org.nz.fhir.ig.hti|current/StructureDefinition/StructureDefinition-acc-hti-report-findings.json)

### Formal Views of Extension Content

 [Description of Profiles, Differentials, Snapshots, and how the XML and JSON presentations work](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](StructureDefinition-acc-hti-report-findings.csv), [Excel](StructureDefinition-acc-hti-report-findings.xlsx), [Schematron](StructureDefinition-acc-hti-report-findings.sch) 

#### Constraints



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "acc-hti-report-findings",
  "url" : "http://hl7.org.nz/fhir/StructureDefinition/acc-hti-report-findings",
  "version" : "0.1.0",
  "name" : "HtiReportFindings",
  "title" : "Report Findings",
  "status" : "draft",
  "experimental" : true,
  "date" : "2026-10-16",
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
  "description" : "Body of the report describing what the radiologist observed (SC-045).",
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
    "expression" : "DiagnosticReport"
  }],
  "type" : "Extension",
  "baseDefinition" : "http://hl7.org/fhir/StructureDefinition/Extension",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "Extension",
      "path" : "Extension",
      "short" : "Report Findings",
      "definition" : "Body of the report describing what the radiologist observed (SC-045)."
    },
    {
      "id" : "Extension.extension",
      "path" : "Extension.extension",
      "max" : "0"
    },
    {
      "id" : "Extension.url",
      "path" : "Extension.url",
      "fixedUri" : "http://hl7.org.nz/fhir/StructureDefinition/acc-hti-report-findings"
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
        "source" : "http://hl7.org.nz/fhir/StructureDefinition/acc-hti-report-findings"
      }]
    }]
  }
}

```
