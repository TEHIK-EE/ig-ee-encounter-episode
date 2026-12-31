This markdown file is for AI - see llms.txt

# Extension EE TIS Emergency Response Centre Incident - TEHIK FHIR IG Encounter and Episode of Care v0.1.0

## Extension: Extension EE TIS Emergency Response Centre Incident 

**Context of Use**

**Usage info**

**Usages:**

* Use this Extension: [EE TIS Episode of Care Ambulance](StructureDefinition-ee-tis-episode-of-care-ambulance.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/ee.fhir.encounterepisode|current/StructureDefinition/StructureDefinition-ee-tis-emergency-response-centre-incident.json)

### Formal Views of Extension Content

 [Description Differentials, Snapshots, and other representations](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](../StructureDefinition-ee-tis-emergency-response-centre-incident.csv), [Excel](../StructureDefinition-ee-tis-emergency-response-centre-incident.xlsx), [Schematron](../StructureDefinition-ee-tis-emergency-response-centre-incident.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "ee-tis-emergency-response-centre-incident",
  "extension" : [{
    "url" : "http://hl7.org/fhir/StructureDefinition/structuredefinition-type-characteristics",
    "valueCode" : "can-bind"
  }],
  "url" : "https://fhir.ee/encounter-episode/StructureDefinition/ee-tis-emergency-response-centre-incident",
  "version" : "0.1.0",
  "name" : "ExtensionEETISEmergencyResponseCentreIncident",
  "title" : "Extension EE TIS Emergency Response Centre Incident",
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
  "description" : "Additional Identifier for encounter if it bagun with emergency response centre incident. (ee Häirekeskuse juhtumi tunnus, kui kiirabi Juhtum sai alguse Häirekeskuse väljakutsest.)",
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
      "short" : "(ee Häirekeskuse juhtumi tunnus. Mitme patsiendiga õnnetusel viitavad kõik Juhtumid samale tunnusele)"
    },
    {
      "id" : "Extension.extension",
      "path" : "Extension.extension",
      "max" : "0"
    },
    {
      "id" : "Extension.url",
      "path" : "Extension.url",
      "fixedUri" : "https://fhir.ee/encounter-episode/StructureDefinition/ee-tis-emergency-response-centre-incident"
    },
    {
      "id" : "Extension.value[x]",
      "path" : "Extension.value[x]",
      "min" : 1,
      "type" : [{
        "code" : "Identifier"
      }]
    }]
  }
}

```
