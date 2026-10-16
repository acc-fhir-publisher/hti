# Identifiers - New Zealand ACC High Tech Imaging (HTI) Implementation Guide v0.1.0

* [**Table of Contents**](toc.md)
* **Identifiers**

## Identifiers

Identifier systems used in this guide.

| | | | |
| :--- | :--- | :--- | :--- |
| ACC45 claim number | `https://standards.digital.health.nz/ns/acc-45-number` | ServiceRequest.identifier | 1..1 |
| NHI | `https://standards.digital.health.nz/ns/nhi-id` | Patient.identifier | 0..1 (NHI or DOB) |
| ACC Vendor ID | `http://hl7.org.nz/fhir/NamingSystem/acc-vendor-id`**(placeholder)** | Organization.identifier | 1..1 |
| HPI Organisation ID | `https://standards.digital.health.nz/ns/hpi-organisation-id` | Organization.identifier | 0..1 |
| ACC Provider ID | `http://hl7.org.nz/fhir/NamingSystem/acc-provider-id`**(placeholder)** | Practitioner.identifier | 1..1 |
| HPI CPN | `https://standards.digital.health.nz/ns/hpi-person-id` | Practitioner.identifier | 0..1 |
| ACC Facility ID | `http://hl7.org.nz/fhir/NamingSystem/acc-facility-id`**(placeholder)** | Location.identifier | 1..1 |
| HPI Facility ID | `https://standards.digital.health.nz/ns/hpi-facility-id` | Location.identifier | 0..1 |

