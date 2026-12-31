<?xml version="1.0" encoding="UTF-8"?>
<sch:schema xmlns:sch="http://purl.oclc.org/dsdl/schematron" queryBinding="xslt2">
  <sch:ns prefix="f" uri="http://hl7.org/fhir"/>
  <sch:ns prefix="h" uri="http://www.w3.org/1999/xhtml"/>
  <!-- 
    This file contains just the constraints for the profile EETISEncounter
    It includes the base constraints for the resource as well.
    Because of the way that schematrons and containment work, 
    you may need to use this schematron fragment to build a, 
    single schematron that validates contained resources (if you have any) 
  -->
  <sch:pattern>
    <sch:title>f:Encounter</sch:title>
    <sch:rule context="f:Encounter">
      <sch:assert test="count(f:extension[@url = 'https://fhir.ee/encounter-episode/StructureDefinition/ee-tis-summary']) &lt;= 1">extension with URL = 'https://fhir.ee/encounter-episode/StructureDefinition/ee-tis-summary': maximum cardinality of 'extension' is 1</sch:assert>
      <sch:assert test="count(f:extension[@url = 'https://fhir.ee/encounter-episode/StructureDefinition/ee-tis-change']) &lt;= 1">extension with URL = 'https://fhir.ee/encounter-episode/StructureDefinition/ee-tis-change': maximum cardinality of 'extension' is 1</sch:assert>
      <sch:assert test="count(f:extension[@url = 'http://hl7.org/fhir/StructureDefinition/encounter-modeOfArrival']) &lt;= 1">extension with URL = 'http://hl7.org/fhir/StructureDefinition/encounter-modeOfArrival': maximum cardinality of 'extension' is 1</sch:assert>
      <sch:assert test="count(f:extension[@url = 'https://fhir.ee/encounter-episode/StructureDefinition/ee-tis-responsible-unit']) &lt;= 1">extension with URL = 'https://fhir.ee/encounter-episode/StructureDefinition/ee-tis-responsible-unit': maximum cardinality of 'extension' is 1</sch:assert>
      <sch:assert test="count(f:type) &gt;= 1">type: minimum cardinality of 'type' is 1</sch:assert>
      <sch:assert test="count(f:type) &lt;= 1">type: maximum cardinality of 'type' is 1</sch:assert>
      <sch:assert test="count(f:basedOn) &lt;= 1">basedOn: maximum cardinality of 'basedOn' is 1</sch:assert>
      <sch:assert test="count(f:careTeam) &lt;= 0">careTeam: maximum cardinality of 'careTeam' is 0</sch:assert>
      <sch:assert test="count(f:appointment) &lt;= 0">appointment: maximum cardinality of 'appointment' is 0</sch:assert>
      <sch:assert test="count(f:plannedStartDate) &lt;= 0">plannedStartDate: maximum cardinality of 'plannedStartDate' is 0</sch:assert>
      <sch:assert test="count(f:plannedEndDate) &lt;= 0">plannedEndDate: maximum cardinality of 'plannedEndDate' is 0</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern>
    <sch:title>f:Encounter/f:admission</sch:title>
    <sch:rule context="f:Encounter/f:admission">
      <sch:assert test="count(f:destination) &lt;= 0">destination: maximum cardinality of 'destination' is 0</sch:assert>
      <sch:assert test="count(f:dischargeDisposition) &lt;= 0">dischargeDisposition: maximum cardinality of 'dischargeDisposition' is 0</sch:assert>
    </sch:rule>
  </sch:pattern>
</sch:schema>
