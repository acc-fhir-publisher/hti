# HTI Procedure Status - New Zealand ACC High Tech Imaging (HTI) Implementation Guide v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **HTI Procedure Status**

## ValueSet: HTI Procedure Status (Experimental) 

| | |
| :--- | :--- |
| *Official URL*:http://hl7.org.nz/fhir/ValueSet/acc-hti-procedure-status | *Version*:0.1.0 |
| Draft as of 2026-10-16 | *Computable Name*:AccHtiProcedureStatusVS |
| **Copyright/Legal**: ACC New Zealand 2026+; Licensed Under Creative Commons No Rights Reserved. | |

 
Procedure.status values allowed for HTI (Service Completion Code). 

 **References** 

* [ACC HTI Procedure](StructureDefinition-acc-hti-procedure.md)

### Logical Definition (CLD)

 

### Expansion

-------

 Explanation of the columns that may appear on this page: 

| | |
| :--- | :--- |
| Level | A few code lists that FHIR defines are hierarchical - each code is assigned a level. In this scheme, some codes are under other codes, and imply that the code they are under also applies |
| System | The source of the definition of the code (when the value set draws in codes defined elsewhere) |
| Code | The code (used as the code in the resource instance) |
| Display | The display (used in the*display*element of a[Coding](http://hl7.org/fhir/R4/datatypes.html#Coding)). If there is no display, implementers should not simply display the code, but map the concept into their application |
| Definition | An explanation of the meaning of the concept |
| Comments | Additional notes about how to use the code |



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "acc-hti-procedure-status",
  "url" : "http://hl7.org.nz/fhir/ValueSet/acc-hti-procedure-status",
  "version" : "0.1.0",
  "name" : "AccHtiProcedureStatusVS",
  "title" : "HTI Procedure Status",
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
  "description" : "Procedure.status values allowed for HTI (Service Completion Code).",
  "copyright" : "ACC New Zealand 2026+; Licensed Under Creative Commons No Rights Reserved.",
  "compose" : {
    "include" : [{
      "system" : "http://hl7.org/fhir/event-status",
      "concept" : [{
        "code" : "completed"
      },
      {
        "code" : "stopped"
      },
      {
        "code" : "not-done"
      }]
    }]
  }
}

```
