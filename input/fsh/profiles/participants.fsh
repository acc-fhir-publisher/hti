Profile: HtiPatient
Parent: $nhi-patient
Id: acc-hti-patient
Title: "ACC HTI Patient"
Description: "The client receiving, or intended to receive, the HTI service. Provides NHI and/or date of birth for client and claim matching."
* insert Hti-Metadata
* identifier[NHI] 0..1
* identifier[NHI] ^short = "Client NHI (SC-004)"
* birthDate 1..1
* birthDate ^short = "Client date of birth (SC-003)"
* birthDate obeys hti-date-not-in-future
* name 1..1
* name ^short = "Client preferred name (NHI marks it with the preferred extension rather than use = official)"
* name.extension[preferred].valueBoolean = true
* name.family 1..1
* name.given 1..2


Profile: HtiOrganization
Parent: $hpi-organization
Id: acc-hti-organization
Title: "ACC HTI Supplier Organization"
Description: "The contracted HTI supplier. ACC Vendor ID and HPI Organisation ID are both mandatory."
* insert Hti-Metadata
* identifier 1..*
* identifier ^slicing.discriminator[0].type = #value
* identifier ^slicing.discriminator[0].path = "use"
* identifier ^slicing.discriminator[1].type = #value
* identifier ^slicing.discriminator[1].path = "system"
* identifier ^slicing.rules = #open
* identifier ^slicing.description = "Slice by identifier system"
* identifier contains accVendorId 1..1
* identifier[orgId] 1..1
* identifier[accVendorId].system = $acc-vendor-id (exactly)
* identifier[accVendorId].use = #official
* identifier[accVendorId].value 1..1
* identifier[accVendorId] ^short = "ACC Vendor ID (SC-005)"
* identifier[orgId].value 1..1
* identifier[orgId] ^short = "HPI Organisation ID"

Profile: HtiPractitioner
Parent: $hpi-practitioner
Id: acc-hti-practitioner
Title: "ACC HTI Practitioner"
Description: "A practitioner participating in the HTI pathway: referring provider, radiologist (service delivered provider) or report provider. ACC Provider ID and HPI CPN are both mandatory."
* insert Hti-Metadata
* identifier 1..*
* identifier ^slicing.discriminator[0].type = #value
* identifier ^slicing.discriminator[0].path = "use"
* identifier ^slicing.discriminator[1].type = #value
* identifier ^slicing.discriminator[1].path = "system"
* identifier ^slicing.rules = #openAtEnd
* identifier ^slicing.description = "Slice by identifier system"
* identifier contains accProviderId 1..1
* identifier[HPI] 1..1
* identifier[accProviderId].system = $acc-provider-id (exactly)
* identifier[accProviderId].use = #official
* identifier[accProviderId].value 1..1
* identifier[accProviderId] ^short = "ACC Provider ID (SC-009 / SC-035 / SC-040)"
* identifier[HPI].value 1..1
* identifier[HPI] ^short = "HPI Common Person Number (CPN)"

Profile: HtiLocation
Parent: $hpi-location
Id: acc-hti-location
Title: "ACC HTI Facility"
Description: "The facility where the HTI procedure took place (or was to take place). ACC Facility ID and HPI Facility ID are both mandatory."
* insert Hti-Metadata
* identifier 1..*
* identifier ^slicing.discriminator[0].type = #value
* identifier ^slicing.discriminator[0].path = "use"
* identifier ^slicing.discriminator[1].type = #value
* identifier ^slicing.discriminator[1].path = "system"
* identifier ^slicing.rules = #open
* identifier ^slicing.description = "Slice by identifier system"
* identifier contains accFacilityId 1..1
* identifier[facId] 1..1
* identifier[accFacilityId].system = $acc-facility-id (exactly)
* identifier[accFacilityId].use = #official
* identifier[accFacilityId].value 1..1
* identifier[accFacilityId] ^short = "ACC Facility ID (SC-007)"
* identifier[facId].value 1..1
* identifier[facId] ^short = "HPI Facility ID"
