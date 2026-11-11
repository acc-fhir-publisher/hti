# ACC HTI ServiceRequest - Exit - New Zealand ACC High Tech Imaging (HTI) Implementation Guide v0.3.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **ACC HTI ServiceRequest - Exit**

## Resource Profile: ACC HTI ServiceRequest - Exit ( Experimental ) 

| | |
| :--- | :--- |
| *Official URL*:http://hl7.org.nz/fhir/StructureDefinition/acc-hti-servicerequest-exit | *Version*:0.3.0 |
| Draft as of 2026-11-11 | *Computable Name*:HtiServiceRequestExit |
| **Copyright/Legal**: ACC New Zealand 2026+; Licensed Under Creative Commons No Rights Reserved. | |

 
The accepted HTI referral, as submitted in an HTI Exit bundle. 

**Usages:**

* Use this Profile: [ACC HTI Exit Bundle](StructureDefinition-acc-hti-exit-bundle.md)
* Refer to this Profile: [ACC HTI DiagnosticReport](StructureDefinition-acc-hti-diagnosticreport.md) and [ACC HTI Procedure](StructureDefinition-acc-hti-procedure.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/hl7.org.nz.fhir.ig.hti|current/StructureDefinition/StructureDefinition-acc-hti-servicerequest-exit.json)

### Formal Views of Profile Content

 [Description of Profiles, Differentials, Snapshots and how the different presentations work](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](StructureDefinition-acc-hti-servicerequest-exit.csv), [Excel](StructureDefinition-acc-hti-servicerequest-exit.xlsx), [Schematron](StructureDefinition-acc-hti-servicerequest-exit.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "acc-hti-servicerequest-exit",
  "url" : "http://hl7.org.nz/fhir/StructureDefinition/acc-hti-servicerequest-exit",
  "version" : "0.3.0",
  "name" : "HtiServiceRequestExit",
  "title" : "ACC HTI ServiceRequest - Exit",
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
  "description" : "The accepted HTI referral, as submitted in an HTI Exit bundle.",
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
  },
  {
    "identity" : "quick",
    "uri" : "http://siframework.org/cqf",
    "name" : "Quality Improvement and Clinical Knowledge (QUICK)"
  }],
  "kind" : "resource",
  "abstract" : false,
  "type" : "ServiceRequest",
  "baseDefinition" : "http://hl7.org.nz/fhir/StructureDefinition/acc-hti-servicerequest",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "ServiceRequest.status",
      "path" : "ServiceRequest.status",
      "short" : "Required by FHIR; not used by ACC. Typically active."
    }]
  }
}

```
