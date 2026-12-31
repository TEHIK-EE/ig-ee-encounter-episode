This markdown file is for AI - see llms.txt

# Extension EE TIS Treatment Capability - TEHIK FHIR IG Encounter and Episode of Care v0.1.0

## Extension: Extension EE TIS Treatment Capability 

**Context of Use**

**Usage info**

**Usages:**

* Use this Extension: [EE TIS Encounter Day Treatment](StructureDefinition-ee-tis-encounter-day-treatment.md), [EE TIS Encounter Emergency](StructureDefinition-ee-tis-encounter-emergency.md) and [EE TIS Encounter Inpatient](StructureDefinition-ee-tis-encounter-inpatient.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/ee.fhir.encounterepisode|current/StructureDefinition/StructureDefinition-ee-tis-treatment-capability.json)

### Formal Views of Extension Content

 [Description Differentials, Snapshots, and other representations](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](../StructureDefinition-ee-tis-treatment-capability.csv), [Excel](../StructureDefinition-ee-tis-treatment-capability.xlsx), [Schematron](../StructureDefinition-ee-tis-treatment-capability.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "ee-tis-treatment-capability",
  "extension" : [{
    "url" : "http://hl7.org/fhir/StructureDefinition/structuredefinition-type-characteristics",
    "valueCode" : "can-bind"
  }],
  "url" : "https://fhir.ee/encounter-episode/StructureDefinition/ee-tis-treatment-capability",
  "version" : "0.1.0",
  "name" : "ExtensionEETISTreatmentCapability",
  "title" : "Extension EE TIS Treatment Capability",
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
  "description" : "Capability of the place where patient was having care. (ee Ravikoha võimekus, millega patsienti Tervishoiukontakti ajal tegelikult raviti. (Endine VOODIPROFIIL))",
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
      "short" : "(ee Ravivõimekuse kanne)"
    },
    {
      "id" : "Extension.extension",
      "path" : "Extension.extension",
      "min" : 4
    },
    {
      "id" : "Extension.extension:functionality",
      "path" : "Extension.extension",
      "sliceName" : "functionality",
      "short" : "(ee Funktsionaalsus: ravikoha põhiline valdkond. Siia vaja loendit!)",
      "min" : 1,
      "max" : "1"
    },
    {
      "id" : "Extension.extension:functionality.extension",
      "path" : "Extension.extension.extension",
      "max" : "0"
    },
    {
      "id" : "Extension.extension:functionality.url",
      "path" : "Extension.extension.url",
      "fixedUri" : "functionality"
    },
    {
      "id" : "Extension.extension:functionality.value[x]",
      "path" : "Extension.extension.value[x]",
      "min" : 1,
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "Extension.extension:specialty",
      "path" : "Extension.extension",
      "sliceName" : "specialty",
      "short" : "(ee Eriala. Siia vaja loendit!)",
      "min" : 1,
      "max" : "1"
    },
    {
      "id" : "Extension.extension:specialty.extension",
      "path" : "Extension.extension.extension",
      "max" : "0"
    },
    {
      "id" : "Extension.extension:specialty.url",
      "path" : "Extension.extension.url",
      "fixedUri" : "specialty"
    },
    {
      "id" : "Extension.extension:specialty.value[x]",
      "path" : "Extension.extension.value[x]",
      "min" : 1,
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "Extension.extension:intensity",
      "path" : "Extension.extension",
      "sliceName" : "intensity",
      "short" : "(ee Ravi intensiivsus. Siia vaja loendit!)",
      "min" : 1,
      "max" : "1"
    },
    {
      "id" : "Extension.extension:intensity.extension",
      "path" : "Extension.extension.extension",
      "max" : "0"
    },
    {
      "id" : "Extension.extension:intensity.url",
      "path" : "Extension.extension.url",
      "fixedUri" : "intensity"
    },
    {
      "id" : "Extension.extension:intensity.value[x]",
      "path" : "Extension.extension.value[x]",
      "min" : 1,
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "Extension.extension:specialCapability",
      "path" : "Extension.extension",
      "sliceName" : "specialCapability",
      "short" : "(ee Erivõimekus, mida ravis tegelikult kasutati. Siia vaja loendit!)",
      "min" : 0,
      "max" : "*"
    },
    {
      "id" : "Extension.extension:specialCapability.extension",
      "path" : "Extension.extension.extension",
      "max" : "0"
    },
    {
      "id" : "Extension.extension:specialCapability.url",
      "path" : "Extension.extension.url",
      "fixedUri" : "specialCapability"
    },
    {
      "id" : "Extension.extension:specialCapability.value[x]",
      "path" : "Extension.extension.value[x]",
      "min" : 1,
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "Extension.extension:period",
      "path" : "Extension.extension",
      "sliceName" : "period",
      "short" : "(ee Kande kehtivuse periood)",
      "min" : 1,
      "max" : "1"
    },
    {
      "id" : "Extension.extension:period.extension",
      "path" : "Extension.extension.extension",
      "max" : "0"
    },
    {
      "id" : "Extension.extension:period.url",
      "path" : "Extension.extension.url",
      "fixedUri" : "period"
    },
    {
      "id" : "Extension.extension:period.value[x]",
      "path" : "Extension.extension.value[x]",
      "min" : 1,
      "type" : [{
        "code" : "Period"
      }]
    },
    {
      "id" : "Extension.extension:period.value[x].start",
      "path" : "Extension.extension.value[x].start",
      "min" : 1
    },
    {
      "id" : "Extension.url",
      "path" : "Extension.url",
      "fixedUri" : "https://fhir.ee/encounter-episode/StructureDefinition/ee-tis-treatment-capability"
    },
    {
      "id" : "Extension.value[x]",
      "path" : "Extension.value[x]",
      "max" : "0"
    }]
  }
}

```
