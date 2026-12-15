# Communication (ee SUHTLUSVIIS) - TEHIK FHIR IG Encounter and Episode of Care v0.1.0

## Extension: Communication (ee SUHTLUSVIIS) 

**Context of Use**

**Usage info**

**Usages:**

* Use this Extension: [EE TIS Encounter](StructureDefinition-ee-tis-encounter.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/ee.fhir.encounterepisode|current/StructureDefinition/StructureDefinition-ee-tis-communication-type.json)

### Formal Views of Extension Content

 [Description Differentials, Snapshots, and other representations](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](../StructureDefinition-ee-tis-communication-type.csv), [Excel](../StructureDefinition-ee-tis-communication-type.xlsx), [Schematron](../StructureDefinition-ee-tis-communication-type.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "ee-tis-communication-type",
  "extension" : [{
    "url" : "http://hl7.org/fhir/StructureDefinition/structuredefinition-type-characteristics",
    "valueCode" : "can-bind"
  }],
  "url" : "https://fhir.ee/encounter-episode/StructureDefinition/ee-tis-communication-type",
  "version" : "0.1.0",
  "name" : "ExtensionEETISCommunicationType",
  "title" : "Communication (ee SUHTLUSVIIS)",
  "status" : "draft",
  "date" : "2026-12-15T08:21:09+00:00",
  "publisher" : "TEHIK",
  "contact" : [{
    "name" : "TEHIK",
    "telecom" : [{
      "system" : "url",
      "value" : "https://www.tehik.ee"
    },
    {
      "system" : "email",
      "value" : "fhir@tehik.ee"
    }]
  },
  {
    "name" : "TEHIK Andmekorraldus",
    "telecom" : [{
      "system" : "email",
      "value" : "andmekorraldus@tehik.ee",
      "use" : "work"
    }]
  }],
  "description" : "Extension for the need of adding type of communication. (ee Suhtlusviis kaug/ video/telefon)",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "EE",
      "display" : "Estonia"
    }]
  }],
  "fhirVersion" : "5.0.0",
  "mapping" : [{
    "identity" : "rim",
    "uri" : "http://hl7.org/v3",
    "name" : "RIM Mapping"
  }],
  "kind" : "complex-type",
  "abstract" : false,
  "context" : [{
    "type" : "element",
    "expression" : "Encounter"
  }],
  "type" : "Extension",
  "baseDefinition" : "http://hl7.org/fhir/StructureDefinition/Extension",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "Extension",
      "path" : "Extension",
      "short" : "Extension for the need of adding type of communication. (ee Suhtlusviis kaug/ video/telefon)"
    },
    {
      "id" : "Extension.extension",
      "path" : "Extension.extension",
      "max" : "0"
    },
    {
      "id" : "Extension.url",
      "path" : "Extension.url",
      "fixedUri" : "https://fhir.ee/encounter-episode/StructureDefinition/ee-tis-communication-type"
    },
    {
      "id" : "Extension.value[x]",
      "path" : "Extension.value[x]",
      "type" : [{
        "code" : "CodeableConcept"
      }],
      "binding" : {
        "description" : "Siia vaja LOENDIT"
      }
    }]
  }
}

```
