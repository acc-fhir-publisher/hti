# IG Home - New Zealand ACC High Tech Imaging (HTI) Implementation Guide v0.4.0

* [**Table of Contents**](toc.md)
* **IG Home**

## IG Home

| | |
| :--- | :--- |
| *Official URL*:http://hl7.org.nz/fhir/ImplementationGuide/hl7.org.nz.fhir.ig.hti | *Version*:0.4.0 |
| Draft as of 2026-11-18 | *Computable Name*:HTI |

This Implementation Guide defines the HL7 FHIR R4 representation of **High Tech Imaging (HTI)** submissions from contracted suppliers to ACC.

It implements **SC HTI - FHIR Alignment and Profiling** **v0.3 (18 Nov 2026)**, which is the primary source for this guide. Earlier requirements workbooks are background only.

> **Status: DRAFT (0.4.0).** Several design points are still open - see [Open Issues](open-issues.md).

### Scope

* HTI Report and HTI Referral Decline submission bundles
* Resource profiles, extensions, value sets and validation rules
* NZ base (NzPatient/NzPractitioner/NzOrganization/NzLocation) with NHI/HPI identifiers, plus mandatory ACC identifiers
* Patient first name and last name for Inbound Docs API mapping

### Out of scope

API design, authentication/authorisation, EOS persistence, downstream reporting and document (PDF) management.

### Core resources

| | |
| :--- | :--- |
| [ServiceRequest](StructureDefinition-acc-hti-servicerequest.md) | Referral received and requested imaging procedure |
| [Procedure](StructureDefinition-acc-hti-procedure.md) | Imaging procedure delivered, stopped or not done |
| [DiagnosticReport](StructureDefinition-acc-hti-diagnosticreport.md) | Radiology report metadata/content |
| [Patient](StructureDefinition-acc-hti-patient.md) | Client (first name, last name and DOB mandatory; NHI optional) |
| [Organization](StructureDefinition-acc-hti-organization.md) | HTI supplier |
| [Practitioner](StructureDefinition-acc-hti-practitioner.md) | Referrer, radiologist, report provider |
| [Location](StructureDefinition-acc-hti-location.md) | Facility |

### Changes in 0.4.0 (FHIR Alignment v0.3)

* Renamed the HTI Exit submission/profile to HTI Report.
* Patient now requires an official name with given and family names for Inbound Docs API mapping.

### Changes in 0.3.0 (FHIR Alignment v0.2)

*  

| | | |
| :--- | :--- | :--- |
| ACC HTI Procedure value set is now the doc’s filter: all SNOMED CT descendants of 363679005 | Imaging (procedure) | . The enumerated list generated from the HTIS-to-SNOMED mapping workbook is removed. |

 
* Removed the free-text extensions **Referral Decline Reason - Other** and **Service Not Completed Reason - Other** and their invariants (not in the document).
* Removed the rule requiring a radiologist unless not-done (not in the document).
* ACC Vendor/Provider/Facility identifier systems defined as NamingSystem resources (no longer placeholders).
* ServiceRequest.status is no longer fixed (document: required by FHIR, not used by ACC; typically `active` for Report, `completed` for Decline).

### Changes in 0.2.0

* Status reason, variance reason and report delay reason codes aligned to FHIR Alignment Appendix 2; status reason value set renamed `acc-hti-procedure-status-reason`; `infrastructure-issue` added (not-done and stopped).
* Procedure accession number (identifier type ACSN), required when completed.
* Imaging technique moved from `Procedure.note` to a DiagnosticReport extension (1..1).
* HPI identifiers mandatory for supplier, practitioners and facility; client DOB mandatory.
* Service Variance Reason - Other extension removed; report delay reason no longer API-enforced.



## Resource Content

```json
{
  "resourceType" : "ImplementationGuide",
  "id" : "hl7.org.nz.fhir.ig.hti",
  "url" : "http://hl7.org.nz/fhir/ImplementationGuide/hl7.org.nz.fhir.ig.hti",
  "version" : "0.4.0",
  "name" : "HTI",
  "title" : "New Zealand ACC High Tech Imaging (HTI) Implementation Guide",
  "status" : "draft",
  "date" : "2026-11-18T01:01:03+00:00",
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
  "description" : "FHIR R4 implementation guide for High Tech Imaging (HTI) submissions to ACC (HTI Report and HTI Referral Decline).",
  "packageId" : "hl7.org.nz.fhir.ig.hti",
  "license" : "CC0-1.0",
  "fhirVersion" : ["4.0.1"],
  "dependsOn" : [{
    "id" : "hl7ext",
    "extension" : [{
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/implementationguide-dependency-comment",
      "valueMarkdown" : "Automatically added as a dependency - all IGs depend on the HL7 Extension Pack"
    }],
    "uri" : "http://hl7.org/fhir/extensions/ImplementationGuide/hl7.fhir.uv.extensions",
    "packageId" : "hl7.fhir.uv.extensions.r4",
    "version" : "5.4.0"
  },
  {
    "id" : "fhir_org_nz_ig_base",
    "uri" : "http://fhir.org.nz/ig/base/ImplementationGuide/fhir.org.nz.ig.base",
    "packageId" : "fhir.org.nz.ig.base",
    "version" : "3.0.0"
  },
  {
    "id" : "hl7_terminology_r4",
    "uri" : "http://terminology.hl7.org/ImplementationGuide/hl7.terminology",
    "packageId" : "hl7.terminology.r4",
    "version" : "5.5.0"
  }],
  "definition" : {
    "extension" : [{
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-internal-dependency",
      "valueCode" : "hl7.fhir.uv.tools.r4#1.3.0"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "copyrightyear"
      },
      {
        "url" : "value",
        "valueString" : "2026+"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "releaselabel"
      },
      {
        "url" : "value",
        "valueString" : "ci-build"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "show-inherited-invariants"
      },
      {
        "url" : "value",
        "valueString" : "false"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "bundle-references-resolve"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "default-version"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "generate-version"
      },
      {
        "url" : "value",
        "valueString" : "r4"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "excludettl"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "excludexml"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "i18n-default-lang"
      },
      {
        "url" : "value",
        "valueString" : "en-NZ"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "autoload-resources"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "path-liquid"
      },
      {
        "url" : "value",
        "valueString" : "template/liquid"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "path-liquid"
      },
      {
        "url" : "value",
        "valueString" : "input/liquid"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "path-qa"
      },
      {
        "url" : "value",
        "valueString" : "temp/qa"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "path-temp"
      },
      {
        "url" : "value",
        "valueString" : "temp/pages"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "path-output"
      },
      {
        "url" : "value",
        "valueString" : "output"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "path-suppressed-warnings"
      },
      {
        "url" : "value",
        "valueString" : "input/ignoreWarnings.txt"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "path-history"
      },
      {
        "url" : "value",
        "valueString" : "http://hl7.org.nz/fhir/history.html"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "template-html"
      },
      {
        "url" : "value",
        "valueString" : "template-page.html"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "template-md"
      },
      {
        "url" : "value",
        "valueString" : "template-page-md.html"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "apply-contact"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "apply-context"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "apply-copyright"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "apply-jurisdiction"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "apply-license"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "apply-publisher"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "apply-version"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "apply-wg"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "active-tables"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "fmm-definition"
      },
      {
        "url" : "value",
        "valueString" : "http://hl7.org/fhir/versions.html#maturity"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "propagate-status"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "excludelogbinaryformat"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "tabbed-snapshots"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    }],
    "resource" : [{
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "NamingSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "NamingSystem-acc-facility-id.html"
      }],
      "reference" : {
        "reference" : "NamingSystem/acc-facility-id"
      },
      "name" : "ACC Facility ID",
      "description" : "ACC-assigned identifier for a supplier facility (location).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-acc-hti-diagnosticreport.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/acc-hti-diagnosticreport"
      },
      "name" : "ACC HTI DiagnosticReport",
      "description" : "Metadata and key content of the radiology report produced for the HTI procedure. The PDF report itself is out of scope.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-acc-hti-location.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/acc-hti-location"
      },
      "name" : "ACC HTI Facility",
      "description" : "The facility where the HTI procedure took place (or was to take place). ACC Facility ID and HPI Facility ID are both mandatory.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-acc-hti-patient.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/acc-hti-patient"
      },
      "name" : "ACC HTI Patient",
      "description" : "The client receiving, or intended to receive, the HTI service. Provides NHI and/or date of birth for client and claim matching.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-acc-hti-practitioner.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/acc-hti-practitioner"
      },
      "name" : "ACC HTI Practitioner",
      "description" : "A practitioner participating in the HTI pathway: referring provider, radiologist (service delivered provider) or report provider. ACC Provider ID and HPI CPN are both mandatory.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-acc-hti-procedure.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/acc-hti-procedure"
      },
      "name" : "ACC HTI Procedure",
      "description" : "The imaging procedure delivered, attempted (stopped) or planned but not done, as part of the HTI pathway.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-acc-hti-procedure.html"
      }],
      "reference" : {
        "reference" : "ValueSet/acc-hti-procedure"
      },
      "name" : "ACC HTI Procedure",
      "description" : "SNOMED CT procedure concepts allowed for HTI requested and delivered procedures: all descendants of 363679005 |Imaging (procedure)| (FHIR Alignment v0.3 Appendix 2). The latest New Zealand Edition of SNOMED CT is to be used; the edition is not pinned in this draft (see Open Issues).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-acc-hti-referral-decline-bundle.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/acc-hti-referral-decline-bundle"
      },
      "name" : "ACC HTI Referral Decline Bundle",
      "description" : "Submitted when the supplier declines an HTI referral; no service or report information is present.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-acc-hti-report-bundle.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/acc-hti-report-bundle"
      },
      "name" : "ACC HTI Report Bundle",
      "description" : "Submitted when the supplier involvement in an HTI pathway has concluded: completed, stopped or not-done imaging services. Amendments and corrections re-use this bundle.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-acc-hti-servicerequest.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/acc-hti-servicerequest"
      },
      "name" : "ACC HTI ServiceRequest (base)",
      "description" : "Common constraints for the HTI referral received by the supplier and the supplier's interpretation of it. Specialised by the Report and Referral Decline profiles.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-acc-hti-servicerequest-decline.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/acc-hti-servicerequest-decline"
      },
      "name" : "ACC HTI ServiceRequest - Referral Decline",
      "description" : "An HTI referral declined by the supplier, with the decline reason.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-acc-hti-servicerequest-report.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/acc-hti-servicerequest-report"
      },
      "name" : "ACC HTI ServiceRequest - Report",
      "description" : "The accepted HTI referral, as submitted in an HTI Report bundle.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-acc-hti-organization.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/acc-hti-organization"
      },
      "name" : "ACC HTI Supplier Organization",
      "description" : "The contracted HTI supplier. ACC Vendor ID and HPI Organisation ID are both mandatory.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "NamingSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "NamingSystem-acc-provider-id.html"
      }],
      "reference" : {
        "reference" : "NamingSystem/acc-provider-id"
      },
      "name" : "ACC Provider ID",
      "description" : "ACC-assigned identifier for a registered provider (practitioner).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "NamingSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "NamingSystem-acc-vendor-id.html"
      }],
      "reference" : {
        "reference" : "NamingSystem/acc-vendor-id"
      },
      "name" : "ACC Vendor ID",
      "description" : "ACC-assigned identifier for a contracted vendor (HTI supplier organisation).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:extension"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-acc-hti-adverse-event-type.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/acc-hti-adverse-event-type"
      },
      "name" : "Adverse Event Type",
      "description" : "Free-text description of a self-identified adverse event (FHIR Alignment v0.3 s4.2).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:extension"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-acc-hti-non-core-service-description.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/acc-hti-non-core-service-description"
      },
      "name" : "Delivered Non-Core Service Description",
      "description" : "Description of a delivered non-core service (SC-029).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:extension"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-acc-hti-first-client-contact-attempt-date.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/acc-hti-first-client-contact-attempt-date"
      },
      "name" : "First Client Contact Attempt Date",
      "description" : "Date the supplier first attempted to contact the client (SC-015). Required when the decline reason is client-not-contactable.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-acc-hti-not-done-reason.html"
      }],
      "reference" : {
        "reference" : "ValueSet/acc-hti-not-done-reason"
      },
      "name" : "HTI Not-Done Reason",
      "description" : "Reasons allowed when Procedure.status = not-done.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-acc-hti-procedure-status.html"
      }],
      "reference" : {
        "reference" : "ValueSet/acc-hti-procedure-status"
      },
      "name" : "HTI Procedure Status",
      "description" : "Procedure.status values allowed for HTI (Service Completion Code).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-acc-hti-procedure-status-reason.html"
      }],
      "reference" : {
        "reference" : "ValueSet/acc-hti-procedure-status-reason"
      },
      "name" : "HTI Procedure Status Reason",
      "description" : "All HTI procedure status reasons. Allowed codes per Procedure.status are constrained by invariants hti-proc-2 and hti-proc-3.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-acc-hti-procedure-status-reason.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/acc-hti-procedure-status-reason"
      },
      "name" : "HTI Procedure Status Reason",
      "description" : "Reasons an HTI imaging procedure was not done or was stopped (Procedure.statusReason). FHIR Alignment v0.3 Appendix 2.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-acc-hti-referral-decline-reason.html"
      }],
      "reference" : {
        "reference" : "ValueSet/acc-hti-referral-decline-reason"
      },
      "name" : "HTI Referral Decline Reason",
      "description" : "HTI referral decline reasons.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-acc-hti-referral-decline-reason.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/acc-hti-referral-decline-reason"
      },
      "name" : "HTI Referral Decline Reason",
      "description" : "Coded reasons an HTI supplier declined a referral.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-acc-hti-report-delay-reason.html"
      }],
      "reference" : {
        "reference" : "ValueSet/acc-hti-report-delay-reason"
      },
      "name" : "HTI Report Delay Reason",
      "description" : "HTI report delay reasons.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-acc-hti-report-delay-reason.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/acc-hti-report-delay-reason"
      },
      "name" : "HTI Report Delay Reason",
      "description" : "Reasons a radiology report was provided outside the agreed timeframe.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-acc-hti-report-type.html"
      }],
      "reference" : {
        "reference" : "ValueSet/acc-hti-report-type"
      },
      "name" : "HTI Report Type",
      "description" : "Single-value value set for DiagnosticReport.code.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-acc-hti-report-type.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/acc-hti-report-type"
      },
      "name" : "HTI Report Type",
      "description" : "DiagnosticReport.code for HTI.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-acc-hti-service-variance-reason.html"
      }],
      "reference" : {
        "reference" : "ValueSet/acc-hti-service-variance-reason"
      },
      "name" : "HTI Service Variance Reason",
      "description" : "HTI service variance reasons.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-acc-hti-service-variance-reason.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/acc-hti-service-variance-reason"
      },
      "name" : "HTI Service Variance Reason",
      "description" : "Reasons the delivered procedure differs from the requested procedure.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-acc-hti-stopped-reason.html"
      }],
      "reference" : {
        "reference" : "ValueSet/acc-hti-stopped-reason"
      },
      "name" : "HTI Stopped Reason",
      "description" : "Reasons allowed when Procedure.status = stopped.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Bundle"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Bundle-hti-referral-decline.html"
      }],
      "reference" : {
        "reference" : "Bundle/hti-referral-decline"
      },
      "name" : "hti-referral-decline",
      "description" : "HTI Referral Decline - client could not be contacted.",
      "exampleCanonical" : "http://hl7.org.nz/fhir/StructureDefinition/acc-hti-referral-decline-bundle"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Bundle"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Bundle-hti-report-completed.html"
      }],
      "reference" : {
        "reference" : "Bundle/hti-report-completed"
      },
      "name" : "hti-report-completed",
      "description" : "HTI Report - procedure completed and reported; MRI requested, CT delivered (variance reason supplied); accession number present.",
      "exampleCanonical" : "http://hl7.org.nz/fhir/StructureDefinition/acc-hti-report-bundle"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Bundle"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Bundle-hti-report-not-done.html"
      }],
      "reference" : {
        "reference" : "Bundle/hti-report-not-done"
      },
      "name" : "hti-report-not-done",
      "description" : "HTI Report - client did not attend; no DiagnosticReport.",
      "exampleCanonical" : "http://hl7.org.nz/fhir/StructureDefinition/acc-hti-report-bundle"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Bundle"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Bundle-hti-report-stopped.html"
      }],
      "reference" : {
        "reference" : "Bundle/hti-report-stopped"
      },
      "name" : "hti-report-stopped",
      "description" : "HTI Report - procedure stopped (claustrophobia); a report is still produced.",
      "exampleCanonical" : "http://hl7.org.nz/fhir/StructureDefinition/acc-hti-report-bundle"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:extension"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-acc-hti-imaging-technique.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/acc-hti-imaging-technique"
      },
      "name" : "Imaging Technique",
      "description" : "The modality with a detailed description of what was undertaken (SC-042). Mandatory on every HTI DiagnosticReport.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:extension"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-acc-hti-referral-decision-date.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/acc-hti-referral-decision-date"
      },
      "name" : "Referral Decision Date",
      "description" : "Date the supplier made a decision on the referral (SC-016).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:extension"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-acc-hti-referral-decline-reason.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/acc-hti-referral-decline-reason"
      },
      "name" : "Referral Decline Reason",
      "description" : "Coded reason the supplier declined the referral (SC-018).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:extension"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-acc-hti-referral-received-date.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/acc-hti-referral-received-date"
      },
      "name" : "Referral Received Date",
      "description" : "Date the HTI supplier received the referral (SC-008).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:extension"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-acc-hti-report-comparison.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/acc-hti-report-comparison"
      },
      "name" : "Report Comparison",
      "description" : "Comparison with previous imaging (SC-044).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:extension"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-acc-hti-report-delay-reason.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/acc-hti-report-delay-reason"
      },
      "name" : "Report Delay Reason",
      "description" : "Coded reason the report was provided outside the agreed timeframe (SC-039).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:extension"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-acc-hti-report-findings.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/acc-hti-report-findings"
      },
      "name" : "Report Findings",
      "description" : "Body of the report describing what the radiologist observed (SC-045).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:extension"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-acc-hti-service-variance-reason.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/acc-hti-service-variance-reason"
      },
      "name" : "Service Variance Reason",
      "description" : "Coded reason the delivered procedure differs from the requested procedure (SC-031).",
      "exampleBoolean" : false
    }],
    "page" : {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
        "valueUrl" : "toc.html"
      }],
      "nameUrl" : "toc.html",
      "title" : "Table of Contents",
      "generation" : "html",
      "page" : [{
        "extension" : [{
          "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
          "valueUrl" : "index.html"
        }],
        "nameUrl" : "index.html",
        "title" : "IG Home",
        "generation" : "markdown"
      },
      {
        "extension" : [{
          "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
          "valueUrl" : "usecases.html"
        }],
        "nameUrl" : "usecases.html",
        "title" : "Submission Types",
        "generation" : "markdown"
      },
      {
        "extension" : [{
          "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
          "valueUrl" : "profiles.html"
        }],
        "nameUrl" : "profiles.html",
        "title" : "Profiles",
        "generation" : "markdown"
      },
      {
        "extension" : [{
          "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
          "valueUrl" : "mapping.html"
        }],
        "nameUrl" : "mapping.html",
        "title" : "Business-to-FHIR Mapping",
        "generation" : "markdown"
      },
      {
        "extension" : [{
          "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
          "valueUrl" : "business-rules.html"
        }],
        "nameUrl" : "business-rules.html",
        "title" : "Business Rules & Validation",
        "generation" : "markdown"
      },
      {
        "extension" : [{
          "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
          "valueUrl" : "terminology.html"
        }],
        "nameUrl" : "terminology.html",
        "title" : "Terminology",
        "generation" : "markdown"
      },
      {
        "extension" : [{
          "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
          "valueUrl" : "identifiers.html"
        }],
        "nameUrl" : "identifiers.html",
        "title" : "Identifiers",
        "generation" : "markdown"
      },
      {
        "extension" : [{
          "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
          "valueUrl" : "open-issues.html"
        }],
        "nameUrl" : "open-issues.html",
        "title" : "Open Issues",
        "generation" : "markdown"
      }]
    },
    "parameter" : [{
      "code" : "path-resource",
      "value" : "input/capabilities"
    },
    {
      "code" : "path-resource",
      "value" : "input/examples"
    },
    {
      "code" : "path-resource",
      "value" : "input/extensions"
    },
    {
      "code" : "path-resource",
      "value" : "input/models"
    },
    {
      "code" : "path-resource",
      "value" : "input/operations"
    },
    {
      "code" : "path-resource",
      "value" : "input/profiles"
    },
    {
      "code" : "path-resource",
      "value" : "input/resources"
    },
    {
      "code" : "path-resource",
      "value" : "input/vocabulary"
    },
    {
      "code" : "path-resource",
      "value" : "input/maps"
    },
    {
      "code" : "path-resource",
      "value" : "input/testing"
    },
    {
      "code" : "path-resource",
      "value" : "input/history"
    },
    {
      "code" : "path-resource",
      "value" : "fsh-generated/resources"
    },
    {
      "code" : "path-pages",
      "value" : "template/config"
    },
    {
      "code" : "path-pages",
      "value" : "input/images"
    },
    {
      "code" : "path-tx-cache",
      "value" : "input-cache/txcache"
    }]
  }
}

```
