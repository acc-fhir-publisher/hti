# HTI Service Variance Reason - New Zealand ACC High Tech Imaging (HTI) Implementation Guide v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **HTI Service Variance Reason**

## ValueSet: HTI Service Variance Reason (Experimental) 

| | |
| :--- | :--- |
| *Official URL*:http://hl7.org.nz/fhir/ValueSet/acc-hti-service-variance-reason | *Version*:0.1.0 |
| Draft as of 2026-10-16 | *Computable Name*:AccHtiServiceVarianceReasonVS |
| **Copyright/Legal**: ACC New Zealand 2026+; Licensed Under Creative Commons No Rights Reserved. | |

 
HTI service variance reasons. 

 **References** 

* [Service Variance Reason](StructureDefinition-acc-hti-service-variance-reason.md)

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
  "id" : "acc-hti-service-variance-reason",
  "url" : "http://hl7.org.nz/fhir/ValueSet/acc-hti-service-variance-reason",
  "version" : "0.1.0",
  "name" : "AccHtiServiceVarianceReasonVS",
  "title" : "HTI Service Variance Reason",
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
  "description" : "HTI service variance reasons.",
  "copyright" : "ACC New Zealand 2026+; Licensed Under Creative Commons No Rights Reserved.",
  "compose" : {
    "include" : [{
      "system" : "http://hl7.org.nz/fhir/CodeSystem/acc-hti-service-variance-reason"
    }]
  }
}

```
