This markdown file is for AI - see llms.txt

# Extension EE TIS Responsible Unit - TEHIK FHIR IG Encounter and Episode of Care v0.1.0

## Extension: Extension EE TIS Responsible Unit 

**Context of Use**

**Usage info**

**Usages:**

* Use this Extension: [EE TIS Encounter Ambulatory](StructureDefinition-ee-tis-encounter-ambulatory.md), [EE TIS Encounter Day Treatment](StructureDefinition-ee-tis-encounter-day-treatment.md), [EE TIS Encounter Emergency](StructureDefinition-ee-tis-encounter-emergency.md) and [EE TIS Encounter Inpatient](StructureDefinition-ee-tis-encounter-inpatient.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/ee.fhir.encounterepisode|current/StructureDefinition/StructureDefinition-ee-tis-responsible-unit.json)

### Formal Views of Extension Content

 [Description Differentials, Snapshots, and other representations](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](../StructureDefinition-ee-tis-responsible-unit.csv), [Excel](../StructureDefinition-ee-tis-responsible-unit.xlsx), [Schematron](../StructureDefinition-ee-tis-responsible-unit.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "ee-tis-responsible-unit",
  "extension" : [{
    "url" : "http://hl7.org/fhir/StructureDefinition/structuredefinition-type-characteristics",
    "valueCode" : "can-bind"
  }],
  "url" : "https://fhir.ee/encounter-episode/StructureDefinition/ee-tis-responsible-unit",
  "version" : "0.1.0",
  "name" : "ExtensionEETISResponsibleUnit",
  "title" : "Extension EE TIS Responsible Unit",
  "status" : "draft",
  "date" : "2026-12-31T10:11:26+00:00",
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
  "description" : "Unit that is responsible for the encounter. (ee TTO struktuuriüksus, mis vastutab Tervishoiukontakti eest.)",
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
      "short" : "(ee Vastutav struktuuriüksus)"
    },
    {
      "id" : "Extension.extension",
      "path" : "Extension.extension",
      "max" : "0"
    },
    {
      "id" : "Extension.url",
      "path" : "Extension.url",
      "fixedUri" : "https://fhir.ee/encounter-episode/StructureDefinition/ee-tis-responsible-unit"
    },
    {
      "id" : "Extension.value[x]",
      "path" : "Extension.value[x]",
      "min" : 1,
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://fhir.ee/spd/StructureDefinition/ee-spd-organization"]
      }]
    },
    {
      "id" : "Extension.value[x].identifier",
      "path" : "Extension.value[x].identifier",
      "short" : "(ee Struktuuriüksuse identifikaator TTO-s)",
      "min" : 1
    },
    {
      "id" : "Extension.value[x].display",
      "path" : "Extension.value[x].display",
      "short" : "(ee Struktuuriüksuse nimetus)",
      "min" : 1
    }]
  }
}

```
