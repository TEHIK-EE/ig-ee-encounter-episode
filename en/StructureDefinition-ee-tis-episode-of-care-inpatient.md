This markdown file is for AI - see llms.txt

# EE TIS Episode of Care Inpatient - TEHIK FHIR IG Encounter and Episode of Care v0.1.0

## Resource Profile: EE TIS Episode of Care Inpatient 

**Usages:**

* This Profile is not used by any profiles in this Specification

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/ee.fhir.encounterepisode|current/StructureDefinition/StructureDefinition-ee-tis-episode-of-care-inpatient.json)

### Formal Views of Profile Content

 [Description Differentials, Snapshots, and other representations](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](../StructureDefinition-ee-tis-episode-of-care-inpatient.csv), [Excel](../StructureDefinition-ee-tis-episode-of-care-inpatient.xlsx), [Schematron](../StructureDefinition-ee-tis-episode-of-care-inpatient.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "ee-tis-episode-of-care-inpatient",
  "url" : "https://fhir.ee/encounter-episode/StructureDefinition/ee-tis-episode-of-care-inpatient",
  "version" : "0.1.0",
  "name" : "EETISEpisodeOfCareInpatient",
  "title" : "EE TIS Episode of Care Inpatient",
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
  "description" : "A profile for inpatient/stationary Episode of Care. (ee Statsionaarne JUHTUM)",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "EE",
      "display" : "Estonia"
    }]
  }],
  "fhirVersion" : "5.0.0",
  "mapping" : [{
    "identity" : "workflow",
    "uri" : "http://hl7.org/fhir/workflow",
    "name" : "Workflow Pattern"
  },
  {
    "identity" : "w5",
    "uri" : "http://hl7.org/fhir/fivews",
    "name" : "FiveWs Pattern Mapping"
  },
  {
    "identity" : "rim",
    "uri" : "http://hl7.org/v3",
    "name" : "RIM Mapping"
  }],
  "kind" : "resource",
  "abstract" : false,
  "type" : "EpisodeOfCare",
  "baseDefinition" : "https://fhir.ee/encounter-episode/StructureDefinition/ee-tis-episode-of-care",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "EpisodeOfCare",
      "path" : "EpisodeOfCare",
      "constraint" : [{
        "key" : "ee-tis-eoc-stat-1",
        "severity" : "error",
        "human" : "Lõpetatud statsionaarsel Juhtumil peab olema perioodi lõpp.",
        "expression" : "status = 'finished' implies period.end.exists()",
        "source" : "https://fhir.ee/encounter-episode/StructureDefinition/ee-tis-episode-of-care-inpatient"
      },
      {
        "key" : "ee-tis-eoc-stat-2",
        "severity" : "error",
        "human" : "Lõpetatud statsionaarsel Juhtumil peab olema seisund haiglast väljakirjutamisel (ÄR-15).",
        "expression" : "status = 'finished' implies extension.where(url = 'https://fhir.ee/encounter-episode/StructureDefinition/ee-tis-discharge-condition').exists()",
        "source" : "https://fhir.ee/encounter-episode/StructureDefinition/ee-tis-episode-of-care-inpatient"
      },
      {
        "key" : "ee-tis-eoc-stat-3",
        "severity" : "error",
        "human" : "Lõpetatud statsionaarsel Juhtumil peab olema haiglaravi lõppemise tulemus.",
        "expression" : "status = 'finished' implies extension.where(url = 'https://fhir.ee/encounter-episode/StructureDefinition/ee-tis-discharge-outcome').exists()",
        "source" : "https://fhir.ee/encounter-episode/StructureDefinition/ee-tis-episode-of-care-inpatient"
      }]
    },
    {
      "id" : "EpisodeOfCare.extension:dischargeCondition",
      "path" : "EpisodeOfCare.extension",
      "sliceName" : "dischargeCondition",
      "short" : "(ee Seisund haiglast väljakirjutamisel. Kohustuslik, kui status=finished)",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Extension",
        "profile" : ["https://fhir.ee/encounter-episode/StructureDefinition/ee-tis-discharge-condition"]
      }]
    },
    {
      "id" : "EpisodeOfCare.extension:dischargeOutcome",
      "path" : "EpisodeOfCare.extension",
      "sliceName" : "dischargeOutcome",
      "short" : "(ee Haiglaravi lõppemise tulemus. Kohustuslik, kui status=finished)",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Extension",
        "profile" : ["https://fhir.ee/encounter-episode/StructureDefinition/ee-tis-discharge-outcome"]
      }]
    },
    {
      "id" : "EpisodeOfCare.type",
      "path" : "EpisodeOfCare.type",
      "short" : "(ee Juhtumi tüüp, alati statsionaarne. Vaja loendit!)"
    },
    {
      "id" : "EpisodeOfCare.period.end",
      "path" : "EpisodeOfCare.period.end",
      "short" : "(ee Juhtumi lõpp. Kohustuslik, kui status=finished)"
    }]
  }
}

```
