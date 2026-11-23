# ACC HTI Procedure - New Zealand ACC High Tech Imaging (HTI) Implementation Guide v0.4.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **ACC HTI Procedure**

## Resource Profile: ACC HTI Procedure ( Experimental ) 

| | |
| :--- | :--- |
| *Official URL*:http://hl7.org.nz/fhir/StructureDefinition/acc-hti-procedure | *Version*:0.4.0 |
| Draft as of 2026-11-18 | *Computable Name*:HtiProcedure |
| **Copyright/Legal**: ACC New Zealand 2026+; Licensed Under Creative Commons No Rights Reserved. | |

 
The imaging procedure delivered, attempted (stopped) or planned but not done, as part of the HTI pathway. 

**Usages:**

* Use this Profile: [ACC HTI Report Bundle](StructureDefinition-acc-hti-report-bundle.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/hl7.org.nz.fhir.ig.hti|current/StructureDefinition/StructureDefinition-acc-hti-procedure.json)

### Formal Views of Profile Content

 [Description of Profiles, Differentials, Snapshots and how the different presentations work](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](StructureDefinition-acc-hti-procedure.csv), [Excel](StructureDefinition-acc-hti-procedure.xlsx), [Schematron](StructureDefinition-acc-hti-procedure.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "acc-hti-procedure",
  "url" : "http://hl7.org.nz/fhir/StructureDefinition/acc-hti-procedure",
  "version" : "0.4.0",
  "name" : "HtiProcedure",
  "title" : "ACC HTI Procedure",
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
  "description" : "The imaging procedure delivered, attempted (stopped) or planned but not done, as part of the HTI pathway.",
  "copyright" : "ACC New Zealand 2026+; Licensed Under Creative Commons No Rights Reserved.",
  "fhirVersion" : "4.0.1",
  "mapping" : [{
    "identity" : "workflow",
    "uri" : "http://hl7.org/fhir/workflow",
    "name" : "Workflow Pattern"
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
    "identity" : "v2",
    "uri" : "http://hl7.org/v2",
    "name" : "HL7 v2 Mapping"
  }],
  "kind" : "resource",
  "abstract" : false,
  "type" : "Procedure",
  "baseDefinition" : "http://hl7.org/fhir/StructureDefinition/Procedure",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "Procedure",
      "path" : "Procedure",
      "constraint" : [{
        "key" : "hti-proc-1",
        "severity" : "error",
        "human" : "statusReason must be absent when status is 'completed' and present otherwise.",
        "expression" : "(status = 'completed') = statusReason.empty()",
        "source" : "http://hl7.org.nz/fhir/StructureDefinition/acc-hti-procedure"
      },
      {
        "key" : "hti-proc-2",
        "severity" : "error",
        "human" : "When status is 'not-done', statusReason must be one of: client-did-not-attend, client-cancelled, supplier-cancelled, unable-to-contact-client, service-no-longer-required, infrastructure-issue, other.",
        "expression" : "status = 'not-done' implies statusReason.coding.where(system='http://hl7.org.nz/fhir/CodeSystem/acc-hti-procedure-status-reason' and code in ('client-did-not-attend' | 'client-cancelled' | 'supplier-cancelled' | 'unable-to-contact-client' | 'service-no-longer-required' | 'infrastructure-issue' | 'other')).exists()",
        "source" : "http://hl7.org.nz/fhir/StructureDefinition/acc-hti-procedure"
      },
      {
        "key" : "hti-proc-3",
        "severity" : "error",
        "human" : "When status is 'stopped', statusReason must be one of: contraindication, claustrophobia, infrastructure-issue, other.",
        "expression" : "status = 'stopped' implies statusReason.coding.where(system='http://hl7.org.nz/fhir/CodeSystem/acc-hti-procedure-status-reason' and code in ('contraindication' | 'claustrophobia' | 'infrastructure-issue' | 'other')).exists()",
        "source" : "http://hl7.org.nz/fhir/StructureDefinition/acc-hti-procedure"
      },
      {
        "key" : "hti-proc-7",
        "severity" : "error",
        "human" : "An accession number (identifier type ACSN) is required when status is 'completed'.",
        "expression" : "status = 'completed' implies identifier.where(type.coding.where(system='http://terminology.hl7.org/CodeSystem/v2-0203' and code='ACSN').exists() and value.exists()).exists()",
        "source" : "http://hl7.org.nz/fhir/StructureDefinition/acc-hti-procedure"
      }]
    },
    {
      "id" : "Procedure.extension",
      "path" : "Procedure.extension",
      "slicing" : {
        "discriminator" : [{
          "type" : "value",
          "path" : "url"
        }],
        "ordered" : false,
        "rules" : "open"
      }
    },
    {
      "id" : "Procedure.extension:nonCoreServiceDescription",
      "path" : "Procedure.extension",
      "sliceName" : "nonCoreServiceDescription",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Extension",
        "profile" : ["http://hl7.org.nz/fhir/StructureDefinition/acc-hti-non-core-service-description"]
      }]
    },
    {
      "id" : "Procedure.extension:adverseEventType",
      "path" : "Procedure.extension",
      "sliceName" : "adverseEventType",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Extension",
        "profile" : ["http://hl7.org.nz/fhir/StructureDefinition/acc-hti-adverse-event-type"]
      }]
    },
    {
      "id" : "Procedure.extension:serviceVarianceReason",
      "path" : "Procedure.extension",
      "sliceName" : "serviceVarianceReason",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Extension",
        "profile" : ["http://hl7.org.nz/fhir/StructureDefinition/acc-hti-service-variance-reason"]
      }]
    },
    {
      "id" : "Procedure.identifier",
      "path" : "Procedure.identifier",
      "slicing" : {
        "discriminator" : [{
          "type" : "pattern",
          "path" : "type"
        }],
        "description" : "Slice by identifier type",
        "rules" : "open"
      }
    },
    {
      "id" : "Procedure.identifier:accessionNumber",
      "path" : "Procedure.identifier",
      "sliceName" : "accessionNumber",
      "short" : "Accession number (PACS image reference); required when status = completed (hti-proc-7)",
      "min" : 0,
      "max" : "1"
    },
    {
      "id" : "Procedure.identifier:accessionNumber.type",
      "path" : "Procedure.identifier.type",
      "min" : 1,
      "patternCodeableConcept" : {
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/v2-0203",
          "code" : "ACSN"
        }]
      }
    },
    {
      "id" : "Procedure.identifier:accessionNumber.value",
      "path" : "Procedure.identifier.value",
      "min" : 1
    },
    {
      "id" : "Procedure.basedOn",
      "path" : "Procedure.basedOn",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://hl7.org.nz/fhir/StructureDefinition/acc-hti-servicerequest-report"]
      }]
    },
    {
      "id" : "Procedure.status",
      "path" : "Procedure.status",
      "short" : "completed | stopped | not-done (Service Completion Code, SC-024)",
      "binding" : {
        "strength" : "required",
        "valueSet" : "http://hl7.org.nz/fhir/ValueSet/acc-hti-procedure-status"
      }
    },
    {
      "id" : "Procedure.statusReason",
      "path" : "Procedure.statusReason",
      "short" : "Procedure status reason (SC-024); see hti-proc-1..3",
      "binding" : {
        "strength" : "required",
        "valueSet" : "http://hl7.org.nz/fhir/ValueSet/acc-hti-procedure-status-reason"
      }
    },
    {
      "id" : "Procedure.statusReason.coding",
      "path" : "Procedure.statusReason.coding",
      "min" : 1,
      "max" : "1"
    },
    {
      "id" : "Procedure.code",
      "path" : "Procedure.code",
      "short" : "Delivered (or planned) procedure (SNOMED CT) (SC-027)",
      "min" : 1,
      "binding" : {
        "strength" : "required",
        "valueSet" : "http://hl7.org.nz/fhir/ValueSet/acc-hti-procedure"
      }
    },
    {
      "id" : "Procedure.subject",
      "path" : "Procedure.subject",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://hl7.org.nz/fhir/StructureDefinition/acc-hti-patient"]
      }]
    },
    {
      "id" : "Procedure.performed[x]",
      "path" : "Procedure.performed[x]",
      "short" : "Service delivered date (planned date when not-done) (SC-026)",
      "min" : 1,
      "type" : [{
        "code" : "dateTime"
      }]
    },
    {
      "id" : "Procedure.performer.actor",
      "path" : "Procedure.performer.actor",
      "short" : "Radiologist provider (service delivered provider)",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://hl7.org.nz/fhir/StructureDefinition/acc-hti-practitioner"]
      }]
    },
    {
      "id" : "Procedure.note",
      "path" : "Procedure.note",
      "comment" : "Imaging technique is carried on the DiagnosticReport (acc-hti-imaging-technique extension).",
      "max" : "0"
    }]
  }
}

```
