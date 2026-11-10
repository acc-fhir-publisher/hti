// base / external
Alias: $v2-0203 = http://terminology.hl7.org/CodeSystem/v2-0203
Alias: $SCT = http://snomed.info/sct
Alias: $event-status = http://hl7.org/fhir/event-status
Alias: $nz-patient = http://hl7.org.nz/fhir/StructureDefinition/NzPatient
Alias: $nz-practitioner = http://hl7.org.nz/fhir/StructureDefinition/NzPractitioner
Alias: $nz-organization = http://hl7.org.nz/fhir/StructureDefinition/NzOrganization
Alias: $nz-location = http://hl7.org.nz/fhir/StructureDefinition/NzLocation

// identifier systems
Alias: $nhi-id = https://standards.digital.health.nz/ns/nhi-id
Alias: $hpi-person-id = https://standards.digital.health.nz/ns/hpi-person-id
Alias: $hpi-organisation-id = https://standards.digital.health.nz/ns/hpi-organisation-id
Alias: $hpi-facility-id = https://standards.digital.health.nz/ns/hpi-facility-id
Alias: $acc-claim-number = https://standards.digital.health.nz/ns/acc-45-number
// ACC operational identifiers - PLACEHOLDER systems, to be confirmed (see Open Issues)
Alias: $acc-vendor-id = http://hl7.org.nz/fhir/NamingSystem/acc-vendor-id
Alias: $acc-provider-id = http://hl7.org.nz/fhir/NamingSystem/acc-provider-id
Alias: $acc-facility-id = http://hl7.org.nz/fhir/NamingSystem/acc-facility-id

// profiles
Alias: $hti-patient = http://hl7.org.nz/fhir/StructureDefinition/acc-hti-patient
Alias: $hti-practitioner = http://hl7.org.nz/fhir/StructureDefinition/acc-hti-practitioner
Alias: $hti-organization = http://hl7.org.nz/fhir/StructureDefinition/acc-hti-organization
Alias: $hti-location = http://hl7.org.nz/fhir/StructureDefinition/acc-hti-location
Alias: $hti-servicerequest = http://hl7.org.nz/fhir/StructureDefinition/acc-hti-servicerequest
Alias: $hti-servicerequest-exit = http://hl7.org.nz/fhir/StructureDefinition/acc-hti-servicerequest-exit
Alias: $hti-servicerequest-decline = http://hl7.org.nz/fhir/StructureDefinition/acc-hti-servicerequest-decline
Alias: $hti-procedure = http://hl7.org.nz/fhir/StructureDefinition/acc-hti-procedure
Alias: $hti-diagnosticreport = http://hl7.org.nz/fhir/StructureDefinition/acc-hti-diagnosticreport
Alias: $hti-exit-bundle = http://hl7.org.nz/fhir/StructureDefinition/acc-hti-exit-bundle
Alias: $hti-referral-decline-bundle = http://hl7.org.nz/fhir/StructureDefinition/acc-hti-referral-decline-bundle

// extensions
Alias: $hti-referral-received-date = http://hl7.org.nz/fhir/StructureDefinition/acc-hti-referral-received-date
Alias: $hti-referral-decision-date = http://hl7.org.nz/fhir/StructureDefinition/acc-hti-referral-decision-date
Alias: $hti-referral-decline-reason = http://hl7.org.nz/fhir/StructureDefinition/acc-hti-referral-decline-reason
Alias: $hti-referral-decline-reason-other = http://hl7.org.nz/fhir/StructureDefinition/acc-hti-referral-decline-reason-other
Alias: $hti-first-client-contact-attempt-date = http://hl7.org.nz/fhir/StructureDefinition/acc-hti-first-client-contact-attempt-date
Alias: $hti-service-not-completed-other-reason = http://hl7.org.nz/fhir/StructureDefinition/acc-hti-service-not-completed-other-reason
Alias: $hti-non-core-service-description = http://hl7.org.nz/fhir/StructureDefinition/acc-hti-non-core-service-description
Alias: $hti-adverse-event-type = http://hl7.org.nz/fhir/StructureDefinition/acc-hti-adverse-event-type
Alias: $hti-service-variance-reason = http://hl7.org.nz/fhir/StructureDefinition/acc-hti-service-variance-reason
Alias: $hti-report-delay-reason = http://hl7.org.nz/fhir/StructureDefinition/acc-hti-report-delay-reason
Alias: $hti-report-comparison = http://hl7.org.nz/fhir/StructureDefinition/acc-hti-report-comparison
Alias: $hti-report-findings = http://hl7.org.nz/fhir/StructureDefinition/acc-hti-report-findings
Alias: $hti-imaging-technique = http://hl7.org.nz/fhir/StructureDefinition/acc-hti-imaging-technique

// terminology
Alias: $hti-procedure-vs = http://hl7.org.nz/fhir/ValueSet/acc-hti-procedure
Alias: $hti-procedure-status-vs = http://hl7.org.nz/fhir/ValueSet/acc-hti-procedure-status
Alias: $hti-procedure-status-reason-cs = http://hl7.org.nz/fhir/CodeSystem/acc-hti-procedure-status-reason
Alias: $hti-procedure-status-reason-vs = http://hl7.org.nz/fhir/ValueSet/acc-hti-procedure-status-reason
Alias: $hti-not-done-reason-vs = http://hl7.org.nz/fhir/ValueSet/acc-hti-not-done-reason
Alias: $hti-stopped-reason-vs = http://hl7.org.nz/fhir/ValueSet/acc-hti-stopped-reason
Alias: $hti-referral-decline-reason-cs = http://hl7.org.nz/fhir/CodeSystem/acc-hti-referral-decline-reason
Alias: $hti-referral-decline-reason-vs = http://hl7.org.nz/fhir/ValueSet/acc-hti-referral-decline-reason
Alias: $hti-service-variance-reason-cs = http://hl7.org.nz/fhir/CodeSystem/acc-hti-service-variance-reason
Alias: $hti-service-variance-reason-vs = http://hl7.org.nz/fhir/ValueSet/acc-hti-service-variance-reason
Alias: $hti-report-delay-reason-cs = http://hl7.org.nz/fhir/CodeSystem/acc-hti-report-delay-reason
Alias: $hti-report-delay-reason-vs = http://hl7.org.nz/fhir/ValueSet/acc-hti-report-delay-reason
Alias: $hti-report-type-cs = http://hl7.org.nz/fhir/CodeSystem/acc-hti-report-type
Alias: $hti-report-type-vs = http://hl7.org.nz/fhir/ValueSet/acc-hti-report-type
