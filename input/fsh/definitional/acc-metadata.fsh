RuleSet: Hti-Metadata
* ^jurisdiction.coding = urn:iso:std:iso:3166-1-2#NZ "New Zealand"
* ^version = "0.1.0"
* ^status = #draft
* ^experimental = true
* ^date = "2026-10-16"
* ^publisher = "ACC New Zealand"
* ^contact[0].telecom[0].system = #email
* ^contact[0].telecom[0].value = "integrationsupport@acc.co.nz"
* ^contact[0].telecom[0].use = #work
* ^copyright = "ACC New Zealand 2026+; Licensed Under Creative Commons No Rights Reserved."

RuleSet: Hti-Extension-Context(path)
* ^context[+].type = #element
* ^context[=].expression = "{path}"

RuleSet: Hti-Simple-Extension(type)
* extension 0..0
* value[x] 1..1
* value[x] only {type}

Invariant: hti-text-max-1000
Description: "Free-text values must be no more than 1000 characters."
Expression: "$this.length() <= 1000"
Severity: #error

Invariant: hti-date-not-in-future
Description: "Date must not be in the future."
Expression: "$this <= today()"
Severity: #error
