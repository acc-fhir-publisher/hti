# Open Issues - New Zealand ACC High Tech Imaging (HTI) Implementation Guide v0.4.0

* [**Table of Contents**](toc.md)
* **Open Issues**

## Open Issues

Open issues and implementation notes for **SC HTI - FHIR Alignment and Profiling** **v0.4.0 (27 Nov 2026)**.

### FHIR R4 compatibility

The alignment document uses some R5 element/type names. This IG is FHIR R4 and uses the corresponding R4 elements:

| | |
| :--- | :--- |
| `ServiceRequest.code``CodeableReference` | `CodeableConcept` |
| `ServiceRequest.location``CodeableReference(Location)` | `locationReference``Reference(Location)` |
| `Procedure.occurrenceDateTime` | `performedDateTime` |
| `DiagnosticReport.conclusion`markdown | `string` |
| `ServiceRequest.note.text`markdown | `string` |

### New Zealand HPI and NHI profiles

The HTI profiles inherit from the official HPI R4 profiles (`HPIOrganization`, `HPIPractitioner`, and `HPILocation`) from HPI IG release 1.4.10. The HPI IG is published as a website but is not available from the standard FHIR package registries, so the profile JSON resources are included in `input/resources` to make the dependency reproducible. The HTI profiles additionally require the ACC identifier slices.

HTI Patient likewise inherits from the official `NhiPatient` profile from NHI IG release 1.6.5 (`hl7.org.nz.fhir.ig.nhi`), included in `input/resources` for the same reason, together with the NHI extensions and `NhiAddress` profile it references. As a result:

* **Deviation from the alignment document:** the alignment document asks for an **official** name, but NhiPatient invariant `nhi-nz-pat-1` only allows `Patient.name.use` to be empty, `nickname`, `maiden` or `temp`. HTI Patient therefore follows NHI: the name used for Inbound Docs API mapping is the one marked with the `iso21090-preferred` extension (`true`), with `use` absent.
* `Patient.name.given` is limited to two values (given name and other given names).
* The `iso21090-preferred` extension is defined for `Address` and `ContactPoint` only in every release of the HL7 extensions package, but NhiPatient requires it on `HumanName`. The IG Publisher therefore reports the example patient as invalid, and every example bundle then fails its patient (and dependent) slice matching. These QA errors come from this upstream NHI defect (NHI’s own example patients use the same encoding) and need to be raised with Health NZ. They are expected in this release and cannot be suppressed.

### SNOMED CT edition

The procedure value set uses all descendants of `363679005 |Imaging (procedure)|` and should use the latest New Zealand Edition of SNOMED CT. The edition URI and version are not pinned by the alignment document, while the IG build terminology service may validate against the International edition.

### Submission semantics

The bundle type is `collection`. API submission semantics and the amendment/correction marker remain outside the scope of this IG.

### Report findings representation

Report findings remain represented by the extension specified by the alignment document rather than an Observation or `presentedForm`.

