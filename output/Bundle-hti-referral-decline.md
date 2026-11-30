# hti-referral-decline - New Zealand ACC High Tech Imaging (HTI) Implementation Guide v0.4.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **hti-referral-decline**

## Example Bundle: hti-referral-decline



## Resource Content

```json
{
  "resourceType" : "Bundle",
  "id" : "hti-referral-decline",
  "meta" : {
    "profile" : ["http://hl7.org.nz/fhir/StructureDefinition/acc-hti-referral-decline-bundle"]
  },
  "type" : "collection",
  "entry" : [{
    "fullUrl" : "https://api.acc.co.nz/fhir/ServiceRequest/hti-sr-decline-1",
    "resource" : {
      "resourceType" : "ServiceRequest",
      "id" : "hti-sr-decline-1",
      "meta" : {
        "profile" : ["http://hl7.org.nz/fhir/StructureDefinition/acc-hti-servicerequest-decline"]
      },
      "text" : {
        "status" : "extensions",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"ServiceRequest_hti-sr-decline-1\"> </a><p class=\"res-header-id\"><b>Generated Narrative: ServiceRequest hti-sr-decline-1</b></p><a name=\"hti-sr-decline-1\"> </a><a name=\"hchti-sr-decline-1\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profile: <a href=\"StructureDefinition-acc-hti-servicerequest-decline.html\">ACC HTI ServiceRequest - Referral Decline</a></p></div><p><b>Referral Received Date</b>: 2026-09-01</p><p><b>Referral Decision Date</b>: 2026-09-05</p><p><b>Referral Decline Reason</b>: <span title=\"Codes:{http://hl7.org.nz/fhir/CodeSystem/acc-hti-referral-decline-reason client-not-contactable}\">Client could not be contacted</span></p><p><b>identifier</b>: <code>https://standards.digital.health.nz/ns/acc-45-number</code>/AB12345</p><p><b>status</b>: Completed</p><p><b>intent</b>: Order</p><p><b>code</b>: <span title=\"Codes:{http://snomed.info/sct 41333006}\">MRI of lumbar spine with contrast</span></p><p><b>subject</b>: <a href=\"Bundle-hti-referral-decline.html#Patient_hti-patient-1\">Alex Example  (no stated gender), DoB: 1980-05-12 ( https://standards.digital.health.nz/ns/nhi-id#NHI#ZZZ0016 (use: official))</a></p><p><b>requester</b>: <a href=\"Bundle-hti-referral-decline.html#Practitioner_hti-referrer-1\">Anonymous Practitioner (https://standards.digital.health.nz/ns/hpi-person-id#HPIProvider#99ZZZZ (use: official))</a></p><p><b>performer</b>: <a href=\"Bundle-hti-referral-decline.html#Organization_hti-supplier-1\">Example Imaging Ltd (https://standards.digital.health.nz/ns/hpi-organisation-id#HPIOrganization#G00001-G (use: official))</a></p><p><b>locationReference</b>: <a href=\"Bundle-hti-referral-decline.html#Location_hti-facility-1\">Example Imaging - Wellington (https://standards.digital.health.nz/ns/hpi-facility-id#HPIFacility#F0K068-D (use: official))</a></p><p><b>note</b>: </p><blockquote><div><p>MRI lumbar spine with contrast - suspected disc herniation following lifting injury.</p>\n</div></blockquote></div>"
      },
      "extension" : [{
        "url" : "http://hl7.org.nz/fhir/StructureDefinition/acc-hti-referral-received-date",
        "valueDate" : "2026-09-01"
      },
      {
        "url" : "http://hl7.org.nz/fhir/StructureDefinition/acc-hti-referral-decision-date",
        "valueDate" : "2026-09-05"
      },
      {
        "url" : "http://hl7.org.nz/fhir/StructureDefinition/acc-hti-referral-decline-reason",
        "valueCodeableConcept" : {
          "coding" : [{
            "system" : "http://hl7.org.nz/fhir/CodeSystem/acc-hti-referral-decline-reason",
            "code" : "client-not-contactable"
          }]
        }
      }],
      "identifier" : [{
        "system" : "https://standards.digital.health.nz/ns/acc-45-number",
        "value" : "AB12345"
      }],
      "status" : "completed",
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
    "fullUrl" : "https://api.acc.co.nz/fhir/Patient/hti-patient-1",
    "resource" : {
      "resourceType" : "Patient",
      "id" : "hti-patient-1",
      "meta" : {
        "profile" : ["http://hl7.org.nz/fhir/StructureDefinition/acc-hti-patient"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Patient_hti-patient-1\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Patient hti-patient-1</b></p><a name=\"hti-patient-1\"> </a><a name=\"hchti-patient-1\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profile: <a href=\"StructureDefinition-acc-hti-patient.html\">ACC HTI Patient</a></p></div><p style=\"border: 1px #661aff solid; background-color: #e6e6ff; padding: 10px;\">Alex Example  (no stated gender), DoB: 1980-05-12 ( https://standards.digital.health.nz/ns/nhi-id#NHI#ZZZ0016 (use: official))</p><hr/></div>"
      },
      "identifier" : [{
        "use" : "official",
        "system" : "https://standards.digital.health.nz/ns/nhi-id",
        "value" : "ZZZ0016"
      }],
      "name" : [{
        "extension" : [{
          "url" : "http://hl7.org/fhir/StructureDefinition/iso21090-preferred",
          "valueBoolean" : true
        }],
        "family" : "Example",
        "given" : ["Alex"]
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
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Organization_hti-supplier-1\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Organization hti-supplier-1</b></p><a name=\"hti-supplier-1\"> </a><a name=\"hchti-supplier-1\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profile: <a href=\"StructureDefinition-acc-hti-organization.html\">ACC HTI Supplier Organization</a></p></div><p style=\"border: 1px #661aff solid; background-color: #e6e6ff; padding: 10px;\">Example Imaging Ltd (https://standards.digital.health.nz/ns/hpi-organisation-id#HPIOrganization#G00001-G (use: official))</p><hr/><table class=\"grid\"><tr><td style=\"background-color: #f3f5da\" title=\"Other Id (see the one above)\">Other Id:</td><td colspan=\"3\"><a href=\"NamingSystem-acc-vendor-id.html\" title=\"ACC-assigned identifier for a contracted vendor (HTI supplier organisation).\">AccVendorId</a>/G12345 (use: official)</td></tr></table></div>"
      },
      "identifier" : [{
        "use" : "official",
        "system" : "https://standards.digital.health.nz/ns/hpi-organisation-id",
        "value" : "G00001-G"
      },
      {
        "use" : "official",
        "system" : "http://hl7.org.nz/fhir/NamingSystem/acc-vendor-id",
        "value" : "G12345"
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
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Location_hti-facility-1\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Location hti-facility-1</b></p><a name=\"hti-facility-1\"> </a><a name=\"hchti-facility-1\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profile: <a href=\"StructureDefinition-acc-hti-location.html\">ACC HTI Facility</a></p></div><p style=\"border: 1px #661aff solid; background-color: #e6e6ff; padding: 10px;\">Example Imaging - Wellington (https://standards.digital.health.nz/ns/hpi-facility-id#HPIFacility#F0K068-D (use: official))</p><hr/><table class=\"grid\"><tr><td style=\"background-color: #f3f5da\" title=\"Other Id (see the one above)\">Other Id:</td><td colspan=\"3\"><a href=\"NamingSystem-acc-facility-id.html\" title=\"ACC-assigned identifier for a supplier facility (location).\">AccFacilityId</a>/F1234 (use: official)</td></tr></table></div>"
      },
      "identifier" : [{
        "use" : "official",
        "system" : "https://standards.digital.health.nz/ns/hpi-facility-id",
        "value" : "F0K068-D"
      },
      {
        "use" : "official",
        "system" : "http://hl7.org.nz/fhir/NamingSystem/acc-facility-id",
        "value" : "F1234"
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
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Practitioner_hti-referrer-1\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Practitioner hti-referrer-1</b></p><a name=\"hti-referrer-1\"> </a><a name=\"hchti-referrer-1\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profile: <a href=\"StructureDefinition-acc-hti-practitioner.html\">ACC HTI Practitioner</a></p></div><p style=\"border: 1px #661aff solid; background-color: #e6e6ff; padding: 10px;\">Anonymous Practitioner (https://standards.digital.health.nz/ns/hpi-person-id#HPIProvider#99ZZZZ (use: official))</p><hr/><table class=\"grid\"><tr><td style=\"background-color: #f3f5da\" title=\"Other Id (see the one above)\">Other Id:</td><td colspan=\"3\"><a href=\"NamingSystem-acc-provider-id.html\" title=\"ACC-assigned identifier for a registered provider (practitioner).\">AccProviderId</a>/J99966 (use: official)</td></tr></table></div>"
      },
      "identifier" : [{
        "use" : "official",
        "system" : "https://standards.digital.health.nz/ns/hpi-person-id",
        "value" : "99ZZZZ"
      },
      {
        "use" : "official",
        "system" : "http://hl7.org.nz/fhir/NamingSystem/acc-provider-id",
        "value" : "J99966"
      }]
    }
  }]
}

```
