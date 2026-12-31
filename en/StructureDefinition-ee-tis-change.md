This markdown file is for AI - see llms.txt

# Extension EE TIS Change - TEHIK FHIR IG Encounter and Episode of Care v0.1.0

## Extension: Extension EE TIS Change 

**Context of Use**

**Usage info**

**Usages:**

* Use this Extension: [EE TIS Encounter](StructureDefinition-ee-tis-encounter.md) and [EE TIS Episode of Care](StructureDefinition-ee-tis-episode-of-care.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/ee.fhir.encounterepisode|current/StructureDefinition/StructureDefinition-ee-tis-change.json)

### Formal Views of Extension Content

 [Description Differentials, Snapshots, and other representations](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](../StructureDefinition-ee-tis-change.csv), [Excel](../StructureDefinition-ee-tis-change.xlsx), [Schematron](../StructureDefinition-ee-tis-change.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "ee-tis-change",
  "extension" : [{
    "url" : "http://hl7.org/fhir/StructureDefinition/structuredefinition-type-characteristics",
    "valueCode" : "can-bind"
  }],
  "url" : "https://fhir.ee/encounter-episode/StructureDefinition/ee-tis-change",
  "version" : "0.1.0",
  "name" : "ExtensionEETISChange",
  "title" : "Extension EE TIS Change",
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
  "description" : "Time and changer of latest modification of encounter/episode. (ee Juhtumi või Tervishoiukontakti viimase muudatuse tegija ja aeg.)",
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
    "expression" : "EpisodeOfCare"
  },
  {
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
      "short" : "(ee Muudatuse andmed)"
    },
    {
      "id" : "Extension.extension",
      "path" : "Extension.extension",
      "min" : 2
    },
    {
      "id" : "Extension.extension:changedBy",
      "path" : "Extension.extension",
      "sliceName" : "changedBy",
      "short" : "(ee Muudatuse tegija)",
      "min" : 1,
      "max" : "1"
    },
    {
      "id" : "Extension.extension:changedBy.extension",
      "path" : "Extension.extension.extension",
      "max" : "0"
    },
    {
      "id" : "Extension.extension:changedBy.url",
      "path" : "Extension.extension.url",
      "fixedUri" : "changedBy"
    },
    {
      "id" : "Extension.extension:changedBy.value[x]",
      "path" : "Extension.extension.value[x]",
      "min" : 1,
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://fhir.ee/spd/StructureDefinition/ee-spd-practitioner",
        "https://fhir.ee/spd/StructureDefinition/ee-spd-practitioner-role"]
      }]
    },
    {
      "id" : "Extension.extension:changedAt",
      "path" : "Extension.extension",
      "sliceName" : "changedAt",
      "short" : "(ee Muutmise aeg)",
      "min" : 1,
      "max" : "1"
    },
    {
      "id" : "Extension.extension:changedAt.extension",
      "path" : "Extension.extension.extension",
      "max" : "0"
    },
    {
      "id" : "Extension.extension:changedAt.url",
      "path" : "Extension.extension.url",
      "fixedUri" : "changedAt"
    },
    {
      "id" : "Extension.extension:changedAt.value[x]",
      "path" : "Extension.extension.value[x]",
      "min" : 1,
      "type" : [{
        "code" : "dateTime"
      }]
    },
    {
      "id" : "Extension.url",
      "path" : "Extension.url",
      "fixedUri" : "https://fhir.ee/encounter-episode/StructureDefinition/ee-tis-change"
    },
    {
      "id" : "Extension.value[x]",
      "path" : "Extension.value[x]",
      "max" : "0"
    }]
  }
}

```
