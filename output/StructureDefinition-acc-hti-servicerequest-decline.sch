<?xml version="1.0" encoding="UTF-8"?>
<sch:schema xmlns:sch="http://purl.oclc.org/dsdl/schematron" queryBinding="xslt2">
  <sch:ns prefix="f" uri="http://hl7.org/fhir"/>
  <sch:ns prefix="h" uri="http://www.w3.org/1999/xhtml"/>
  <!-- 
    This file contains just the constraints for the profile HtiServiceRequest
    It includes the base constraints for the resource as well.
    Because of the way that schematrons and containment work, 
    you may need to use this schematron fragment to build a, 
    single schematron that validates contained resources (if you have any) 
  -->
  <sch:pattern>
    <sch:title>f:ServiceRequest</sch:title>
    <sch:rule context="f:ServiceRequest">
      <sch:assert test="count(f:extension[@url = 'http://hl7.org.nz/fhir/StructureDefinition/acc-hti-referral-received-date']) &gt;= 1">extension with URL = 'http://hl7.org.nz/fhir/StructureDefinition/acc-hti-referral-received-date': minimum cardinality of 'extension' is 1</sch:assert>
      <sch:assert test="count(f:extension[@url = 'http://hl7.org.nz/fhir/StructureDefinition/acc-hti-referral-received-date']) &lt;= 1">extension with URL = 'http://hl7.org.nz/fhir/StructureDefinition/acc-hti-referral-received-date': maximum cardinality of 'extension' is 1</sch:assert>
      <sch:assert test="count(f:extension[@url = 'http://hl7.org.nz/fhir/StructureDefinition/acc-hti-referral-decision-date']) &gt;= 1">extension with URL = 'http://hl7.org.nz/fhir/StructureDefinition/acc-hti-referral-decision-date': minimum cardinality of 'extension' is 1</sch:assert>
      <sch:assert test="count(f:extension[@url = 'http://hl7.org.nz/fhir/StructureDefinition/acc-hti-referral-decision-date']) &lt;= 1">extension with URL = 'http://hl7.org.nz/fhir/StructureDefinition/acc-hti-referral-decision-date': maximum cardinality of 'extension' is 1</sch:assert>
      <sch:assert test="count(f:extension[@url = 'http://hl7.org.nz/fhir/StructureDefinition/acc-hti-referral-decline-reason']) &gt;= 1">extension with URL = 'http://hl7.org.nz/fhir/StructureDefinition/acc-hti-referral-decline-reason': minimum cardinality of 'extension' is 1</sch:assert>
      <sch:assert test="count(f:extension[@url = 'http://hl7.org.nz/fhir/StructureDefinition/acc-hti-referral-decline-reason']) &lt;= 1">extension with URL = 'http://hl7.org.nz/fhir/StructureDefinition/acc-hti-referral-decline-reason': maximum cardinality of 'extension' is 1</sch:assert>
      <sch:assert test="count(f:extension[@url = 'http://hl7.org.nz/fhir/StructureDefinition/acc-hti-referral-decline-reason-other']) &lt;= 1">extension with URL = 'http://hl7.org.nz/fhir/StructureDefinition/acc-hti-referral-decline-reason-other': maximum cardinality of 'extension' is 1</sch:assert>
      <sch:assert test="count(f:extension[@url = 'http://hl7.org.nz/fhir/StructureDefinition/acc-hti-first-client-contact-attempt-date']) &lt;= 1">extension with URL = 'http://hl7.org.nz/fhir/StructureDefinition/acc-hti-first-client-contact-attempt-date': maximum cardinality of 'extension' is 1</sch:assert>
    </sch:rule>
  </sch:pattern>
</sch:schema>
