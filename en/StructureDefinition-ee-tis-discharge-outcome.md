This markdown file is for AI - see llms.txt

# Extension EE TIS Discharge Outcome - TEHIK FHIR IG Encounter and Episode of Care v0.1.0

## Extension: Extension EE TIS Discharge Outcome 

**Context of Use**

**Usage info**

**Usages:**

* Use this Extension: [EE TIS Episode of Care Inpatient](StructureDefinition-ee-tis-episode-of-care-inpatient.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/ee.fhir.encounterepisode|current/StructureDefinition/StructureDefinition-ee-tis-discharge-outcome.json)

### Formal Views of Extension Content

 [Description Differentials, Snapshots, and other representations](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](../StructureDefinition-ee-tis-discharge-outcome.csv), [Excel](../StructureDefinition-ee-tis-discharge-outcome.xlsx), [Schematron](../StructureDefinition-ee-tis-discharge-outcome.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "ee-tis-discharge-outcome",
  "extension" : [{
    "url" : "http://hl7.org/fhir/StructureDefinition/structuredefinition-type-characteristics",
    "valueCode" : "can-bind"
  }],
  "url" : "https://fhir.ee/encounter-episode/StructureDefinition/ee-tis-discharge-outcome",
  "version" : "0.1.0",
  "name" : "ExtensionEETISDischargeOutcome",
  "title" : "Extension EE TIS Discharge Outcome",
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
  "description" : "Discharge outcome. (ee Kuhu patsient haiglast väljakirjutamisel suunati või suundus.)",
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
  }],
  "type" : "Extension",
  "baseDefinition" : "http://hl7.org/fhir/StructureDefinition/Extension",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "Extension",
      "path" : "Extension",
      "short" : "(ee Haiglaravi lõppemise tulemus)"
    },
    {
      "id" : "Extension.extension:disposition",
      "path" : "Extension.extension",
      "sliceName" : "disposition",
      "short" : "(ee Patsiendi suunamise või suundumise tüüp. BB! Vaja loendit!)",
      "min" : 0,
      "max" : "1"
    },
    {
      "id" : "Extension.extension:disposition.extension",
      "path" : "Extension.extension.extension",
      "max" : "0"
    },
    {
      "id" : "Extension.extension:disposition.url",
      "path" : "Extension.extension.url",
      "fixedUri" : "disposition"
    },
    {
      "id" : "Extension.extension:disposition.value[x]",
      "path" : "Extension.extension.value[x]",
      "min" : 1,
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "Extension.extension:destination",
      "path" : "Extension.extension",
      "sliceName" : "destination",
      "short" : "(ee TTO, kuhu patsient suunati)",
      "min" : 0,
      "max" : "1"
    },
    {
      "id" : "Extension.extension:destination.extension",
      "path" : "Extension.extension.extension",
      "max" : "0"
    },
    {
      "id" : "Extension.extension:destination.url",
      "path" : "Extension.extension.url",
      "fixedUri" : "destination"
    },
    {
      "id" : "Extension.extension:destination.value[x]",
      "path" : "Extension.extension.value[x]",
      "min" : 1,
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://fhir.ee/spd/StructureDefinition/ee-spd-organization"]
      }]
    },
    {
      "id" : "Extension.extension:note",
      "path" : "Extension.extension",
      "sliceName" : "note",
      "short" : "(ee Suundumise vabatekstiline täpsustus)",
      "min" : 0,
      "max" : "1"
    },
    {
      "id" : "Extension.extension:note.extension",
      "path" : "Extension.extension.extension",
      "max" : "0"
    },
    {
      "id" : "Extension.extension:note.url",
      "path" : "Extension.extension.url",
      "fixedUri" : "note"
    },
    {
      "id" : "Extension.extension:note.value[x]",
      "path" : "Extension.extension.value[x]",
      "min" : 1,
      "type" : [{
        "code" : "string"
      }]
    },
    {
      "id" : "Extension.url",
      "path" : "Extension.url",
      "fixedUri" : "https://fhir.ee/encounter-episode/StructureDefinition/ee-tis-discharge-outcome"
    },
    {
      "id" : "Extension.value[x]",
      "path" : "Extension.value[x]",
      "max" : "0"
    }]
  }
}

```
