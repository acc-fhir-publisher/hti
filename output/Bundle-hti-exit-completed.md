# hti-exit-completed - New Zealand ACC High Tech Imaging (HTI) Implementation Guide v0.3.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **hti-exit-completed**

## Example Bundle: hti-exit-completed



## Resource Content

```json
{
  "resourceType" : "Bundle",
  "id" : "hti-exit-completed",
  "meta" : {
    "profile" : ["http://hl7.org.nz/fhir/StructureDefinition/acc-hti-exit-bundle"]
  },
  "type" : "collection",
  "entry" : [{
    "fullUrl" : "https://api.acc.co.nz/fhir/ServiceRequest/hti-sr-exit-1",
    "resource" : {
      "resourceType" : "ServiceRequest",
      "id" : "hti-sr-exit-1",
      "meta" : {
        "profile" : ["http://hl7.org.nz/fhir/StructureDefinition/acc-hti-servicerequest-exit"]
      },
      "text" : {
        "status" : "extensions",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"ServiceRequest_hti-sr-exit-1\"> </a><p class=\"res-header-id\"><b>Generated Narrative: ServiceRequest hti-sr-exit-1</b></p><a name=\"hti-sr-exit-1\"> </a><a name=\"hchti-sr-exit-1\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profile: <a href=\"StructureDefinition-acc-hti-servicerequest-exit.html\">ACC HTI ServiceRequest - Exit</a></p></div><p><b>Referral Received Date</b>: 2026-09-01</p><p><b>Referral Decision Date</b>: 2026-09-02</p><p><b>identifier</b>: <code>https://standards.digital.health.nz/ns/acc-45-number</code>/AB12345</p><p><b>status</b>: Active</p><p><b>intent</b>: Order</p><p><b>code</b>: <span title=\"Codes:{http://snomed.info/sct 41333006}\">MRI of lumbar spine with contrast</span></p><p><b>subject</b>: <a href=\"Bundle-hti-exit-completed.html#Patient_hti-patient-1\">Anonymous Patient (no stated gender), DoB: 1980-05-12 ( https://standards.digital.health.nz/ns/nhi-id#NHI#ZZZ0016 (use: official))</a></p><p><b>requester</b>: <a href=\"Bundle-hti-exit-completed.html#Practitioner_hti-referrer-1\">Anonymous Practitioner (http://hl7.org.nz/fhir/NamingSystem/acc-provider-id#AccProviderId#J99966)</a></p><p><b>performer</b>: <a href=\"Bundle-hti-exit-completed.html#Organization_hti-supplier-1\">Example Imaging Ltd (http://hl7.org.nz/fhir/NamingSystem/acc-vendor-id#AccVendorId#G12345)</a></p><p><b>locationReference</b>: <a href=\"Bundle-hti-exit-completed.html#Location_hti-facility-1\">Example Imaging - Wellington (http://hl7.org.nz/fhir/NamingSystem/acc-facility-id#AccFacilityId#F1234)</a></p><p><b>note</b>: </p><blockquote><div><p>MRI lumbar spine with contrast - suspected disc herniation following lifting injury.</p>\n</div></blockquote></div>"
      },
      "extension" : [{
        "url" : "http://hl7.org.nz/fhir/StructureDefinition/acc-hti-referral-received-date",
        "valueDate" : "2026-09-01"
      },
      {
        "url" : "http://hl7.org.nz/fhir/StructureDefinition/acc-hti-referral-decision-date",
        "valueDate" : "2026-09-02"
      }],
      "identifier" : [{
        "system" : "https://standards.digital.health.nz/ns/acc-45-number",
        "value" : "AB12345"
      }],
      "status" : "active",
      "intent" : "order",
      "code" : {
        "coding" : [{
          "system" : "http://snomed.info/sct",
          "code" : "41333006",
          "display" : "MRI of lumbar spine with contrast"
        }]
      },
      "subject" : {
        "reference" : "Patient/hti-patient-1"
      },
      "requester" : {
        "reference" : "Practitioner/hti-referrer-1"
      },
      "performer" : [{
        "reference" : "Organization/hti-supplier-1"
      }],
      "locationReference" : [{
        "reference" : "Location/hti-facility-1"
      }],
      "note" : [{
        "text" : "MRI lumbar spine with contrast - suspected disc herniation following lifting injury."
      }]
    }
  },
  {
    "fullUrl" : "https://api.acc.co.nz/fhir/Procedure/hti-proc-completed-1",
    "resource" : {
      "resourceType" : "Procedure",
      "id" : "hti-proc-completed-1",
      "meta" : {
        "profile" : ["http://hl7.org.nz/fhir/StructureDefinition/acc-hti-procedure"]
      },
      "text" : {
        "status" : "extensions",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Procedure_hti-proc-completed-1\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Procedure hti-proc-completed-1</b></p><a name=\"hti-proc-completed-1\"> </a><a name=\"hchti-proc-completed-1\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profile: <a href=\"StructureDefinition-acc-hti-procedure.html\">ACC HTI Procedure</a></p></div><p><b>Service Variance Reason</b>: <span title=\"Codes:{http://hl7.org.nz/fhir/CodeSystem/acc-hti-service-variance-reason appropriateness}\">Clinical appropriateness</span></p><p><b>identifier</b>: Accession ID/ACC-EXIM-20260910-0042</p><p><b>basedOn</b>: <a href=\"Bundle-hti-exit-completed.html#ServiceRequest_hti-sr-exit-1\">ServiceRequest MRI of lumbar spine with contrast</a></p><p><b>status</b>: Completed</p><p><b>code</b>: <span title=\"Codes:{http://snomed.info/sct 90523008}\">CT of lumbar spine with contrast</span></p><p><b>subject</b>: <a href=\"Bundle-hti-exit-completed.html#Patient_hti-patient-1\">Anonymous Patient (no stated gender), DoB: 1980-05-12 ( https://standards.digital.health.nz/ns/nhi-id#NHI#ZZZ0016 (use: official))</a></p><p><b>performed</b>: 2026-09-10</p><h3>Performers</h3><table class=\"grid\"><tr><td style=\"display: none\">-</td><td><b>Actor</b></td></tr><tr><td style=\"display: none\">*</td><td><a href=\"Bundle-hti-exit-completed.html#Practitioner_hti-radiologist-1\">Anonymous Practitioner (http://hl7.org.nz/fhir/NamingSystem/acc-provider-id#AccProviderId#R12345)</a></td></tr></table></div>"
      },
      "extension" : [{
        "url" : "http://hl7.org.nz/fhir/StructureDefinition/acc-hti-service-variance-reason",
        "valueCodeableConcept" : {
          "coding" : [{
            "system" : "http://hl7.org.nz/fhir/CodeSystem/acc-hti-service-variance-reason",
            "code" : "appropriateness"
          }]
        }
      }],
      "identifier" : [{
        "type" : {
          "coding" : [{
            "system" : "http://terminology.hl7.org/CodeSystem/v2-0203",
            "code" : "ACSN"
          }]
        },
        "value" : "ACC-EXIM-20260910-0042"
      }],
      "basedOn" : [{
        "reference" : "ServiceRequest/hti-sr-exit-1"
      }],
      "status" : "completed",
      "code" : {
        "coding" : [{
          "system" : "http://snomed.info/sct",
          "code" : "90523008",
          "display" : "CT of lumbar spine with contrast"
        }]
      },
      "subject" : {
        "reference" : "Patient/hti-patient-1"
      },
      "performedDateTime" : "2026-09-10",
      "performer" : [{
        "actor" : {
          "reference" : "Practitioner/hti-radiologist-1"
        }
      }]
    }
  },
  {
    "fullUrl" : "https://api.acc.co.nz/fhir/DiagnosticReport/hti-report-1",
    "resource" : {
      "resourceType" : "DiagnosticReport",
      "id" : "hti-report-1",
      "meta" : {
        "profile" : ["http://hl7.org.nz/fhir/StructureDefinition/acc-hti-diagnosticreport"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"DiagnosticReport_hti-report-1\"> </a><p class=\"res-header-id\"><b>Generated Narrative: DiagnosticReport hti-report-1</b></p><a name=\"hti-report-1\"> </a><a name=\"hchti-report-1\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profile: <a href=\"StructureDefinition-acc-hti-diagnosticreport.html\">ACC HTI DiagnosticReport</a></p></div><h2><span title=\"Codes:{http://hl7.org.nz/fhir/CodeSystem/acc-hti-report-type hti-report}\">ACC HTI Diagnostic Report</span> </h2><table class=\"grid\"><tr><td>Subject</td><td>Anonymous Patient (no stated gender), DoB: 1980-05-12 ( https://standards.digital.health.nz/ns/nhi-id#NHI#ZZZ0016 (use: official))</td></tr><tr><td>Reported</td><td>2026-09-11 09:30:00+1200</td></tr></table><p><b>Report Details</b></p><p>L4/5 posterior disc protrusion contacting the descending left L5 nerve root.</p></div>"
      },
      "extension" : [{
        "url" : "http://hl7.org.nz/fhir/StructureDefinition/acc-hti-imaging-technique",
        "valueString" : "CT lumbar spine with IV contrast; axial acquisition with sagittal and coronal reformats."
      },
      {
        "url" : "http://hl7.org.nz/fhir/StructureDefinition/acc-hti-report-findings",
        "valueString" : "Posterior disc protrusion at L4/5 contacting the descending left L5 nerve root. No fracture. Vertebral body heights maintained."
      },
      {
        "url" : "http://hl7.org.nz/fhir/StructureDefinition/acc-hti-report-comparison",
        "valueString" : "No prior imaging available for comparison."
      }],
      "basedOn" : [{
        "reference" : "ServiceRequest/hti-sr-exit-1"
      }],
      "status" : "final",
      "code" : {
        "coding" : [{
          "system" : "http://hl7.org.nz/fhir/CodeSystem/acc-hti-report-type",
          "code" : "hti-report"
        }]
      },
      "subject" : {
        "reference" : "Patient/hti-patient-1"
      },
      "issued" : "2026-09-11T09:30:00+12:00",
      "resultsInterpreter" : [{
        "reference" : "Practitioner/hti-report-provider-1"
      }],
      "conclusion" : "L4/5 posterior disc protrusion contacting the descending left L5 nerve root."
    }
  },
  {
    "fullUrl" : "https://api.acc.co.nz/fhir/Patient/hti-patient-1",
    "resource" : {
      "resourceType" : "Patient",
      "id" : "hti-patient-1",
      "meta" : {
        "profile" : ["http://hl7.org.nz/fhir/StructureDefinition/acc-hti-patient"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Patient_hti-patient-1\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Patient hti-patient-1</b></p><a name=\"hti-patient-1\"> </a><a name=\"hchti-patient-1\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profile: <a href=\"StructureDefinition-acc-hti-patient.html\">ACC HTI Patient</a></p></div><p style=\"border: 1px #661aff solid; background-color: #e6e6ff; padding: 10px;\">Anonymous Patient (no stated gender), DoB: 1980-05-12 ( https://standards.digital.health.nz/ns/nhi-id#NHI#ZZZ0016 (use: official))</p><hr/></div>"
      },
      "identifier" : [{
        "use" : "official",
        "system" : "https://standards.digital.health.nz/ns/nhi-id",
        "value" : "ZZZ0016"
      }],
      "birthDate" : "1980-05-12"
    }
  },
  {
    "fullUrl" : "https://api.acc.co.nz/fhir/Organization/hti-supplier-1",
    "resource" : {
      "resourceType" : "Organization",
      "id" : "hti-supplier-1",
      "meta" : {
        "profile" : ["http://hl7.org.nz/fhir/StructureDefinition/acc-hti-organization"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Organization_hti-supplier-1\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Organization hti-supplier-1</b></p><a name=\"hti-supplier-1\"> </a><a name=\"hchti-supplier-1\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profile: <a href=\"StructureDefinition-acc-hti-organization.html\">ACC HTI Supplier Organization</a></p></div><p style=\"border: 1px #661aff solid; background-color: #e6e6ff; padding: 10px;\">Example Imaging Ltd (http://hl7.org.nz/fhir/NamingSystem/acc-vendor-id#AccVendorId#G12345)</p><hr/><table class=\"grid\"><tr><td style=\"background-color: #f3f5da\" title=\"Other Id (see the one above)\">Other Id:</td><td colspan=\"3\">HPIOrganization/G00001-G</td></tr></table></div>"
      },
      "identifier" : [{
        "system" : "http://hl7.org.nz/fhir/NamingSystem/acc-vendor-id",
        "value" : "G12345"
      },
      {
        "system" : "https://standards.digital.health.nz/ns/hpi-organisation-id",
        "value" : "G00001-G"
      }],
      "name" : "Example Imaging Ltd"
    }
  },
  {
    "fullUrl" : "https://api.acc.co.nz/fhir/Location/hti-facility-1",
    "resource" : {
      "resourceType" : "Location",
      "id" : "hti-facility-1",
      "meta" : {
        "profile" : ["http://hl7.org.nz/fhir/StructureDefinition/acc-hti-location"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Location_hti-facility-1\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Location hti-facility-1</b></p><a name=\"hti-facility-1\"> </a><a name=\"hchti-facility-1\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profile: <a href=\"StructureDefinition-acc-hti-location.html\">ACC HTI Facility</a></p></div><p style=\"border: 1px #661aff solid; background-color: #e6e6ff; padding: 10px;\">Example Imaging - Wellington (http://hl7.org.nz/fhir/NamingSystem/acc-facility-id#AccFacilityId#F1234)</p><hr/><table class=\"grid\"><tr><td style=\"background-color: #f3f5da\" title=\"Other Id (see the one above)\">Other Id:</td><td colspan=\"3\">HPIFacility/F0K068-D</td></tr></table></div>"
      },
      "identifier" : [{
        "system" : "http://hl7.org.nz/fhir/NamingSystem/acc-facility-id",
        "value" : "F1234"
      },
      {
        "system" : "https://standards.digital.health.nz/ns/hpi-facility-id",
        "value" : "F0K068-D"
      }],
      "name" : "Example Imaging - Wellington"
    }
  },
  {
    "fullUrl" : "https://api.acc.co.nz/fhir/Practitioner/hti-referrer-1",
    "resource" : {
      "resourceType" : "Practitioner",
      "id" : "hti-referrer-1",
      "meta" : {
        "profile" : ["http://hl7.org.nz/fhir/StructureDefinition/acc-hti-practitioner"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Practitioner_hti-referrer-1\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Practitioner hti-referrer-1</b></p><a name=\"hti-referrer-1\"> </a><a name=\"hchti-referrer-1\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profile: <a href=\"StructureDefinition-acc-hti-practitioner.html\">ACC HTI Practitioner</a></p></div><p style=\"border: 1px #661aff solid; background-color: #e6e6ff; padding: 10px;\">Anonymous Practitioner (http://hl7.org.nz/fhir/NamingSystem/acc-provider-id#AccProviderId#J99966)</p><hr/><table class=\"grid\"><tr><td style=\"background-color: #f3f5da\" title=\"Other Id (see the one above)\">Other Id:</td><td colspan=\"3\">HPIProvider/99ZZZZ</td></tr></table></div>"
      },
      "identifier" : [{
        "system" : "http://hl7.org.nz/fhir/NamingSystem/acc-provider-id",
        "value" : "J99966"
      },
      {
        "system" : "https://standards.digital.health.nz/ns/hpi-person-id",
        "value" : "99ZZZZ"
      }]
    }
  },
  {
    "fullUrl" : "https://api.acc.co.nz/fhir/Practitioner/hti-radiologist-1",
    "resource" : {
      "resourceType" : "Practitioner",
      "id" : "hti-radiologist-1",
      "meta" : {
        "profile" : ["http://hl7.org.nz/fhir/StructureDefinition/acc-hti-practitioner"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Practitioner_hti-radiologist-1\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Practitioner hti-radiologist-1</b></p><a name=\"hti-radiologist-1\"> </a><a name=\"hchti-radiologist-1\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profile: <a href=\"StructureDefinition-acc-hti-practitioner.html\">ACC HTI Practitioner</a></p></div><p style=\"border: 1px #661aff solid; background-color: #e6e6ff; padding: 10px;\">Anonymous Practitioner (http://hl7.org.nz/fhir/NamingSystem/acc-provider-id#AccProviderId#R12345)</p><hr/><table class=\"grid\"><tr><td style=\"background-color: #f3f5da\" title=\"Other Id (see the one above)\">Other Id:</td><td colspan=\"3\">HPIProvider/99ZZRA</td></tr></table></div>"
      },
      "identifier" : [{
        "system" : "http://hl7.org.nz/fhir/NamingSystem/acc-provider-id",
        "value" : "R12345"
      },
      {
        "system" : "https://standards.digital.health.nz/ns/hpi-person-id",
        "value" : "99ZZRA"
      }]
    }
  },
  {
    "fullUrl" : "https://api.acc.co.nz/fhir/Practitioner/hti-report-provider-1",
    "resource" : {
      "resourceType" : "Practitioner",
      "id" : "hti-report-provider-1",
      "meta" : {
        "profile" : ["http://hl7.org.nz/fhir/StructureDefinition/acc-hti-practitioner"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Practitioner_hti-report-provider-1\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Practitioner hti-report-provider-1</b></p><a name=\"hti-report-provider-1\"> </a><a name=\"hchti-report-provider-1\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profile: <a href=\"StructureDefinition-acc-hti-practitioner.html\">ACC HTI Practitioner</a></p></div><p style=\"border: 1px #661aff solid; background-color: #e6e6ff; padding: 10px;\">Anonymous Practitioner (http://hl7.org.nz/fhir/NamingSystem/acc-provider-id#AccProviderId#R67890)</p><hr/><table class=\"grid\"><tr><td style=\"background-color: #f3f5da\" title=\"Other Id (see the one above)\">Other Id:</td><td colspan=\"3\">HPIProvider/99ZZRB</td></tr></table></div>"
      },
      "identifier" : [{
        "system" : "http://hl7.org.nz/fhir/NamingSystem/acc-provider-id",
        "value" : "R67890"
      },
      {
        "system" : "https://standards.digital.health.nz/ns/hpi-person-id",
        "value" : "99ZZRB"
      }]
    }
  }]
}

```
