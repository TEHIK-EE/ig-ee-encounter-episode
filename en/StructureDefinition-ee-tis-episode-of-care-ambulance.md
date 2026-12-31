This markdown file is for AI - see llms.txt

# EE TIS Episode of Care Ambulance - TEHIK FHIR IG Encounter and Episode of Care v0.1.0

## Resource Profile: EE TIS Episode of Care Ambulance 

**Usages:**

* This Profile is not used by any profiles in this Specification

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/ee.fhir.encounterepisode|current/StructureDefinition/StructureDefinition-ee-tis-episode-of-care-ambulance.json)

### Formal Views of Profile Content

 [Description Differentials, Snapshots, and other representations](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](../StructureDefinition-ee-tis-episode-of-care-ambulance.csv), [Excel](../StructureDefinition-ee-tis-episode-of-care-ambulance.xlsx), [Schematron](../StructureDefinition-ee-tis-episode-of-care-ambulance.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "ee-tis-episode-of-care-ambulance",
  "url" : "https://fhir.ee/encounter-episode/StructureDefinition/ee-tis-episode-of-care-ambulance",
  "version" : "0.1.0",
  "name" : "EETISEpisodeOfCareAmbulance",
  "title" : "EE TIS Episode of Care Ambulance",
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
  "description" : "A profile for ambulance Episode of Care. (ee Kiirabi JUHTUM)",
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
        "key" : "ee-tis-eoc-amb-1",
        "severity" : "error",
        "human" : "Kiirabi Juhtumi olek saab olla ainult aktiivne, lõpetatud või ekslikult sisestatud.",
        "expression" : "status = 'active' or status = 'finished' or status = 'entered-in-error'",
        "source" : "https://fhir.ee/encounter-episode/StructureDefinition/ee-tis-episode-of-care-ambulance"
      }]
    },
    {
      "id" : "EpisodeOfCare.extension:ercIncident",
      "path" : "EpisodeOfCare.extension",
      "sliceName" : "ercIncident",
      "short" : "(ee Viide Häirekeskuse juhtumile, kui Juhtum sai alguse Häirekeskuse väljakutsest)",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Extension",
        "profile" : ["https://fhir.ee/encounter-episode/StructureDefinition/ee-tis-emergency-response-centre-incident"]
      }]
    },
    {
      "id" : "EpisodeOfCare.status",
      "path" : "EpisodeOfCare.status",
      "short" : "(ee Juhtumi elutsükli olek. Kiirabil ainult active, finished ja entered-in-error)"
    },
    {
      "id" : "EpisodeOfCare.type",
      "path" : "EpisodeOfCare.type",
      "short" : "(ee Juhtumi tüüp, alati kiirabi. Siia vaja loendit!)"
    },
    {
      "id" : "EpisodeOfCare.period",
      "path" : "EpisodeOfCare.period",
      "short" : "(ee Juhtumi tegelik periood. Planeeritud perioodi kiirabil ei ole)"
    }]
  }
}

```
