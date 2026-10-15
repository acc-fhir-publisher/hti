Profile: HtiPatient
Parent: $nz-patient
Id: acc-hti-patient
Title: "ACC HTI Patient"
Description: "The client receiving, or intended to receive, the HTI service. Provides NHI and/or date of birth for client and claim matching."
* insert Hti-Metadata
* identifier[NHI] 0..1
* identifier[NHI] ^short = "Client NHI (SC-004)"
* birthDate ^short = "Client date of birth (SC-003)"
* birthDate obeys hti-date-not-in-future
* obeys hti-pat-1

Invariant: hti-pat-1
Description: "Either an NHI identifier or a birthDate (or both) must be supplied."
Expression: "identifier.where(system='https://standards.digital.health.nz/ns/nhi-id').exists() or birthDate.exists()"
Severity: #error

Profile: HtiOrganization
Parent: $nz-organization
Id: acc-hti-organization
Title: "ACC HTI Supplier Organization"
Description: "The contracted HTI supplier. ACC Vendor ID is mandatory; HPI Organisation ID is optional."
* insert Hti-Metadata
* identifier 1..*
* identifier ^slicing.discriminator.type = #value
* identifier ^slicing.discriminator.path = "system"
* identifier ^slicing.rules = #open
* identifier ^slicing.description = "Slice by identifier system"
* identifier contains accVendorId 1..1 and hpiOrganisationId 0..1
* identifier[accVendorId].system = $acc-vendor-id (exactly)
* identifier[accVendorId].value 1..1
* identifier[accVendorId] ^short = "ACC Vendor ID (SC-005)"
* identifier[hpiOrganisationId].system = $hpi-organisation-id (exactly)
* identifier[hpiOrganisationId].value 1..1
* identifier[hpiOrganisationId] ^short = "HPI Organisation ID"

Profile: HtiPractitioner
Parent: $nz-practitioner
Id: acc-hti-practitioner
Title: "ACC HTI Practitioner"
Description: "A practitioner participating in the HTI pathway: referring provider, radiologist (service delivered provider) or report provider. ACC Provider ID is mandatory; HPI CPN is optional."
* insert Hti-Metadata
* identifier 1..*
* identifier ^slicing.discriminator.type = #value
* identifier ^slicing.discriminator.path = "system"
* identifier ^slicing.rules = #open
* identifier ^slicing.description = "Slice by identifier system"
* identifier contains accProviderId 1..1 and hpiPersonId 0..1
* identifier[accProviderId].system = $acc-provider-id (exactly)
* identifier[accProviderId].value 1..1
* identifier[accProviderId] ^short = "ACC Provider ID (SC-009 / SC-035 / SC-040)"
* identifier[hpiPersonId].system = $hpi-person-id (exactly)
* identifier[hpiPersonId].value 1..1
* identifier[hpiPersonId] ^short = "HPI Common Person Number (CPN)"

Profile: HtiLocation
Parent: $nz-location
Id: acc-hti-location
Title: "ACC HTI Facility"
Description: "The facility where the HTI procedure took place (or was to take place). ACC Facility ID is mandatory; HPI Facility ID is optional."
* insert Hti-Metadata
* identifier 1..*
* identifier ^slicing.discriminator.type = #value
* identifier ^slicing.discriminator.path = "system"
* identifier ^slicing.rules = #open
* identifier ^slicing.description = "Slice by identifier system"
* identifier contains accFacilityId 1..1 and hpiFacilityId 0..1
* identifier[accFacilityId].system = $acc-facility-id (exactly)
* identifier[accFacilityId].value 1..1
* identifier[accFacilityId] ^short = "ACC Facility ID (SC-007)"
* identifier[hpiFacilityId].system = $hpi-facility-id (exactly)
* identifier[hpiFacilityId].value 1..1
* identifier[hpiFacilityId] ^short = "HPI Facility ID"
