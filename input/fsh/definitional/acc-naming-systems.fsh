RuleSet: HtiNamingSystem(name, uri, desc)
* name = "{name}"
* status = #draft
* kind = #identifier
* date = "2026-11-18"
* publisher = "ACC New Zealand"
* responsible = "ACC New Zealand"
* jurisdiction = urn:iso:std:iso:3166#NZ "New Zealand"
* description = "{desc}"
* usage = "Defined by the ACC HTI IG (FHIR Alignment v0.4.0 leaves identifier systems to the IG)."
* uniqueId[0].type = #uri
* uniqueId[0].value = "{uri}"
* uniqueId[0].preferred = true

Instance: acc-vendor-id
InstanceOf: NamingSystem
Title: "ACC Vendor ID"
Usage: #definition
* insert HtiNamingSystem(AccVendorId, http://hl7.org.nz/fhir/NamingSystem/acc-vendor-id, ACC-assigned identifier for a contracted vendor (HTI supplier organisation\).)

Instance: acc-provider-id
InstanceOf: NamingSystem
Title: "ACC Provider ID"
Usage: #definition
* insert HtiNamingSystem(AccProviderId, http://hl7.org.nz/fhir/NamingSystem/acc-provider-id, ACC-assigned identifier for a registered provider (practitioner\).)

Instance: acc-facility-id
InstanceOf: NamingSystem
Title: "ACC Facility ID"
Usage: #definition
* insert HtiNamingSystem(AccFacilityId, http://hl7.org.nz/fhir/NamingSystem/acc-facility-id, ACC-assigned identifier for a supplier facility (location\).)
