# ACC HTI Procedure - New Zealand ACC High Tech Imaging (HTI) Implementation Guide v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **ACC HTI Procedure**

## Resource Profile: ACC HTI Procedure ( Experimental ) 

| | |
| :--- | :--- |
| *Official URL*:http://hl7.org.nz/fhir/StructureDefinition/acc-hti-procedure | *Version*:0.1.0 |
| Draft as of 2026-10-16 | *Computable Name*:HtiProcedure |
| **Copyright/Legal**: ACC New Zealand 2026+; Licensed Under Creative Commons No Rights Reserved. | |

 
The imaging procedure delivered, attempted (stopped) or planned but not done, as part of the HTI pathway. 

**Usages:**

* Use this Profile: [ACC HTI Exit Bundle](StructureDefinition-acc-hti-exit-bundle.md)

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
  "version" : "0.1.0",
  "name" : "HtiProcedure",
  "title" : "ACC HTI Procedure",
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
        "human" : "When status is 'not-done', statusReason must be one of: did-not-attend, client-cancelled, supplier-cancelled, unable-to-contact-client, service-no-longer-required, other.",
        "expression" : "status = 'not-done' implies statusReason.coding.where(system='http://hl7.org.nz/fhir/CodeSystem/acc-hti-service-not-completed-reason' and code in ('did-not-attend' | 'client-cancelled' | 'supplier-cancelled' | 'unable-to-contact-client' | 'service-no-longer-required' | 'other')).exists()",
        "source" : "http://hl7.org.nz/fhir/StructureDefinition/acc-hti-procedure"
      },
      {
        "key" : "hti-proc-3",
        "severity" : "error",
        "human" : "When status is 'stopped', statusReason must be one of: contraindication, claustrophobia, other.",
        "expression" : "status = 'stopped' implies statusReason.coding.where(system='http://hl7.org.nz/fhir/CodeSystem/acc-hti-service-not-completed-reason' and code in ('contraindication' | 'claustrophobia' | 'other')).exists()",
        "source" : "http://hl7.org.nz/fhir/StructureDefinition/acc-hti-procedure"
      },
      {
        "key" : "hti-proc-4",
        "severity" : "error",
        "human" : "Service Not Completed Reason - Other must be supplied if, and only if, statusReason is 'other'.",
        "expression" : "statusReason.coding.where(code='other').exists() = extension('http://hl7.org.nz/fhir/StructureDefinition/acc-hti-service-not-completed-other-reason').exists()",
        "source" : "http://hl7.org.nz/fhir/StructureDefinition/acc-hti-procedure"
      },
      {
        "key" : "hti-proc-5",
        "severity" : "error",
        "human" : "Service Variance Reason - Other must be supplied if, and only if, the service variance reason is 'other'.",
        "expression" : "extension('http://hl7.org.nz/fhir/StructureDefinition/acc-hti-service-variance-reason').value.coding.where(code='other').exists() = extension('http://hl7.org.nz/fhir/StructureDefinition/acc-hti-service-variance-reason-other').exists()",
        "source" : "http://hl7.org.nz/fhir/StructureDefinition/acc-hti-procedure"
      },
      {
        "key" : "hti-proc-6",
        "severity" : "error",
        "human" : "Imaging technique (note) and the radiologist (performer) are required unless status is 'not-done'.",
        "expression" : "status != 'not-done' implies (note.text.exists() and performer.actor.exists())",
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
      "id" : "Procedure.extension:serviceNotCompletedOtherReason",
      "path" : "Procedure.extension",
      "sliceName" : "serviceNotCompletedOtherReason",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Extension",
        "profile" : ["http://hl7.org.nz/fhir/StructureDefinition/acc-hti-service-not-completed-other-reason"]
      }]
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
      "id" : "Procedure.extension:serviceVarianceReasonOther",
      "path" : "Procedure.extension",
      "sliceName" : "serviceVarianceReasonOther",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Extension",
        "profile" : ["http://hl7.org.nz/fhir/StructureDefinition/acc-hti-service-variance-reason-other"]
      }]
    },
    {
      "id" : "Procedure.basedOn",
      "path" : "Procedure.basedOn",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://hl7.org.nz/fhir/StructureDefinition/acc-hti-servicerequest-exit"]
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
      "short" : "Service not completed reason (SC-024); see hti-proc-1..3",
      "binding" : {
        "strength" : "required",
        "valueSet" : "http://hl7.org.nz/fhir/ValueSet/acc-hti-service-not-completed-reason"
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
      "short" : "Service delivered date (SC-026)",
      "min" : 1,
      "type" : [{
        "code" : "dateTime"
      }]
    },
    {
      "id" : "Procedure.performer.actor",
      "path" : "Procedure.performer.actor",
      "short" : "Service delivered provider / radiologist (SC-035)",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://hl7.org.nz/fhir/StructureDefinition/acc-hti-practitioner"]
      }]
    },
    {
      "id" : "Procedure.note",
      "path" : "Procedure.note",
      "max" : "1"
    },
    {
      "id" : "Procedure.note.text",
      "path" : "Procedure.note.text",
      "short" : "Imaging technique (SC-042)"
    }]
  }
}

```
