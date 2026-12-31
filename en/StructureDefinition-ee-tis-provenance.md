This markdown file is for AI - see llms.txt

# Provenance: EE TIS Muudatuse tegija - TEHIK FHIR IG Encounter and Episode of Care v0.1.0

## Resource Profile: Provenance: EE TIS Muudatuse tegija 

**Usages:**

* This Profile is not used by any profiles in this Specification

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/ee.fhir.encounterepisode|current/StructureDefinition/StructureDefinition-ee-tis-provenance.json)

### Formal Views of Profile Content

 [Description Differentials, Snapshots, and other representations](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](../StructureDefinition-ee-tis-provenance.csv), [Excel](../StructureDefinition-ee-tis-provenance.xlsx), [Schematron](../StructureDefinition-ee-tis-provenance.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "ee-tis-provenance",
  "url" : "https://fhir.ee/encounter-episode/StructureDefinition/ee-tis-provenance",
  "version" : "0.1.0",
  "name" : "EETISProvenance",
  "title" : "Provenance: EE TIS Muudatuse tegija",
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
  "description" : "Juhtumi või Tervishoiukontakti iga versiooni muudatuse tegija ja muutmise aeg.",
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
  },
  {
    "identity" : "w3c.prov",
    "uri" : "http://www.w3.org/ns/prov",
    "name" : "W3C PROV"
  },
  {
    "identity" : "fhirauditevent",
    "uri" : "http://hl7.org/fhir/auditevent",
    "name" : "FHIR AuditEvent Mapping"
  }],
  "kind" : "resource",
  "abstract" : false,
  "type" : "Provenance",
  "baseDefinition" : "http://hl7.org/fhir/StructureDefinition/Provenance",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "Provenance",
      "path" : "Provenance",
      "short" : "(ee Muudatuse andmed)"
    },
    {
      "id" : "Provenance.target",
      "path" : "Provenance.target",
      "short" : "(ee Muudetud Juhtumi või Tervishoiukontakti versioon)",
      "max" : "1",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://fhir.ee/encounter-episode/StructureDefinition/ee-tis-encounter",
        "https://fhir.ee/encounter-episode/StructureDefinition/ee-tis-episode-of-care"]
      }]
    },
    {
      "id" : "Provenance.recorded",
      "path" : "Provenance.recorded",
      "short" : "(ee Muutmise aeg. Ei asenda tegeliku perioodi aega)",
      "min" : 1
    },
    {
      "id" : "Provenance.agent",
      "path" : "Provenance.agent",
      "short" : "(ee Muudatuse tegija)",
      "max" : "1"
    },
    {
      "id" : "Provenance.agent.who",
      "path" : "Provenance.agent.who",
      "short" : "(ee Muudatuse teinud isik. Muuda viide SPD-le!)",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://hl7.org/fhir/StructureDefinition/Practitioner",
        "http://hl7.org/fhir/StructureDefinition/PractitionerRole"]
      }]
    }]
  }
}

```
