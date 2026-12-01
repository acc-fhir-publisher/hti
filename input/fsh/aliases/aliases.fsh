// base / external
Alias: $v2-0203 = http://terminology.hl7.org/CodeSystem/v2-0203
Alias: $SCT = http://snomed.info/sct
Alias: $event-status = http://hl7.org/fhir/event-status
// version-pinned: multiple hl7.terminology versions are in the dependency tree
Alias: $v3-service-delivery-location-role-type-vs = http://terminology.hl7.org/ValueSet/v3-ServiceDeliveryLocationRoleType|3.0.0
Alias: $nz-patient = http://hl7.org.nz/fhir/StructureDefinition/NzPatient
Alias: $nz-practitioner = http://hl7.org.nz/fhir/StructureDefinition/NzPractitioner
Alias: $nz-organization = http://hl7.org.nz/fhir/StructureDefinition/NzOrganization
Alias: $nz-location = http://hl7.org.nz/fhir/StructureDefinition/NzLocation
Alias: $hpi-practitioner = http://hl7.org.nz/fhir/StructureDefinition/HPIPractitioner
Alias: $hpi-organization = http://hl7.org.nz/fhir/StructureDefinition/HPIOrganization
Alias: $hpi-location = http://hl7.org.nz/fhir/StructureDefinition/HPILocation

// identifier systems
Alias: $nhi-id = https://standards.digital.health.nz/ns/nhi-id
Alias: $hpi-person-id = https://standards.digital.health.nz/ns/hpi-person-id
Alias: $hpi-organisation-id = https://standards.digital.health.nz/ns/hpi-organisation-id
Alias: $hpi-facility-id = https://standards.digital.health.nz/ns/hpi-facility-id
Alias: $acc-claim-number = https://standards.digital.health.nz/ns/acc-45-number
// ACC operational identifiers - systems defined by this IG (see definitional/acc-naming-systems.fsh)
Alias: $acc-vendor-id = http://hl7.org.nz/fhir/NamingSystem/acc-vendor-id
Alias: $acc-provider-id = http://hl7.org.nz/fhir/NamingSystem/acc-provider-id
Alias: $acc-facility-id = http://hl7.org.nz/fhir/NamingSystem/acc-facility-id

// profiles
Alias: $hti-patient = http://hl7.org.nz/fhir/StructureDefinition/acc-hti-patient
Alias: $hti-practitioner = http://hl7.org.nz/fhir/StructureDefinition/acc-hti-practitioner
Alias: $hti-organization = http://hl7.org.nz/fhir/StructureDefinition/acc-hti-organization
Alias: $hti-location = http://hl7.org.nz/fhir/StructureDefinition/acc-hti-location
Alias: $hti-servicerequest = http://hl7.org.nz/fhir/StructureDefinition/acc-hti-servicerequest
Alias: $hti-servicerequest-report = http://hl7.org.nz/fhir/StructureDefinition/acc-hti-servicerequest-report
Alias: $hti-servicerequest-decline = http://hl7.org.nz/fhir/StructureDefinition/acc-hti-servicerequest-decline
Alias: $hti-procedure = http://hl7.org.nz/fhir/StructureDefinition/acc-hti-procedure
Alias: $hti-diagnosticreport = http://hl7.org.nz/fhir/StructureDefinition/acc-hti-diagnosticreport
Alias: $hti-report-bundle = http://hl7.org.nz/fhir/StructureDefinition/acc-hti-report-bundle
Alias: $hti-referral-decline-bundle = http://hl7.org.nz/fhir/StructureDefinition/acc-hti-referral-decline-bundle

// extensions
Alias: $hti-referral-received-date = http://hl7.org.nz/fhir/StructureDefinition/acc-hti-referral-received-date
Alias: $hti-referral-decision-date = http://hl7.org.nz/fhir/StructureDefinition/acc-hti-referral-decision-date
Alias: $hti-referral-decline-reason = http://hl7.org.nz/fhir/StructureDefinition/acc-hti-referral-decline-reason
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
