# ACC HTI Procedure - New Zealand ACC High Tech Imaging (HTI) Implementation Guide v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **ACC HTI Procedure**

## ValueSet: ACC HTI Procedure (Experimental) 

| | |
| :--- | :--- |
| *Official URL*:http://hl7.org.nz/fhir/ValueSet/acc-hti-procedure | *Version*:0.1.0 |
| Draft as of 2026-10-16 | *Computable Name*:AccHtiProcedureVS |
| **Copyright/Legal**: ACC New Zealand 2026+; Licensed Under Creative Commons No Rights Reserved. | |

 

| | | |
| :--- | :--- | :--- |
| DRAFT placeholder for the constrained ACC HTI Procedure value set (SNOMED CT). Until ACC publishes the enumerated set, any SNOMED CT descendant of 363679005 | Imaging (procedure) | is allowed. Concepts carry modality, body site, laterality, multi-region and contrast. ACC service item codes (e.g. R11A, T30) are NOT used here. |

 

 **References** 

* [ACC HTI Procedure](StructureDefinition-acc-hti-procedure.md)
* [ACC HTI ServiceRequest (base)](StructureDefinition-acc-hti-servicerequest.md)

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
  "id" : "acc-hti-procedure",
  "url" : "http://hl7.org.nz/fhir/ValueSet/acc-hti-procedure",
  "version" : "0.1.0",
  "name" : "AccHtiProcedureVS",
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
  "description" : "DRAFT placeholder for the constrained ACC HTI Procedure value set (SNOMED CT). Until ACC publishes the enumerated set, any SNOMED CT descendant of 363679005 |Imaging (procedure)| is allowed. Concepts carry modality, body site, laterality, multi-region and contrast. ACC service item codes (e.g. R11A, T30) are NOT used here.",
  "copyright" : "ACC New Zealand 2026+; Licensed Under Creative Commons No Rights Reserved.",
  "compose" : {
    "include" : [{
      "system" : "http://snomed.info/sct",
      "filter" : [{
        "property" : "concept",
        "op" : "is-a",
        "value" : "363679005"
      }]
    }]
  }
}

```
