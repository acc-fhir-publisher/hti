Open issues and implementation notes for *SC HTI - FHIR Alignment and Profiling* **v0.4.0 (27 Nov 2026)**.

### FHIR R4 compatibility

The alignment document uses some R5 element/type names. This IG is FHIR R4 and uses the corresponding R4 elements:

| Alignment document | FHIR R4 implementation |
|---|---|
| `ServiceRequest.code` `CodeableReference` | `CodeableConcept` |
| `ServiceRequest.location` `CodeableReference(Location)` | `locationReference` `Reference(Location)` |
| `Procedure.occurrenceDateTime` | `performedDateTime` |
| `DiagnosticReport.conclusion` markdown | `string` |
| `ServiceRequest.note.text` markdown | `string` |

### New Zealand base profiles

The HTI Organization, Practitioner and Location profiles inherit from the official HPI R4 profiles (`HPIOrganization`, `HPIPractitioner`, and `HPILocation`) from HPI IG release 1.4.10. The HPI IG is published as a website but is not available from the standard FHIR package registries, so the profile JSON resources are included in `input/resources` to make the dependency reproducible. The included `HPILocation` has one local change: its `Location.operationalStatus` binding is pinned to `http://terminology.hl7.org/ValueSet/v2-0116|3.0.0`, because more than one version of that ValueSet is in the dependency tree. The HTI profiles additionally require the ACC identifier slices.

HTI Patient inherits from `NzPatient` (`fhir.org.nz.ig.base`), not the NHI `NhiPatient` profile. NhiPatient requires the `iso21090-preferred` extension on `Patient.name`, but every release of the HL7 extensions package allows that extension only on `Address` and `ContactPoint`, so conformant patients fail validation. NhiPatient also does not allow `Patient.name.use = official`, which the alignment document requires.

### SNOMED CT edition

The procedure value set uses all descendants of `363679005 |Imaging (procedure)|` and should use the latest New Zealand Edition of SNOMED CT. The edition URI and version are not pinned by the alignment document, while the IG build terminology service may validate against the International edition.

### Submission semantics

The bundle type is `collection`. API submission semantics and the amendment/correction marker remain outside the scope of this IG.

### Report findings representation

Report findings remain represented by the extension specified by the alignment document rather than an Observation or `presentedForm`.
