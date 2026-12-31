This markdown file is for AI - see llms.txt

# EE TIS Encounter Day Treatment - TEHIK FHIR IG Encounter and Episode of Care v0.1.0

## Resource Profile: EE TIS Encounter Day Treatment 

**Usages:**

* This Profile is not used by any profiles in this Specification

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/ee.fhir.encounterepisode|current/StructureDefinition/StructureDefinition-ee-tis-encounter-day-treatment.json)

### Formal Views of Profile Content

 [Description Differentials, Snapshots, and other representations](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](../StructureDefinition-ee-tis-encounter-day-treatment.csv), [Excel](../StructureDefinition-ee-tis-encounter-day-treatment.xlsx), [Schematron](../StructureDefinition-ee-tis-encounter-day-treatment.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "ee-tis-encounter-day-treatment",
  "url" : "https://fhir.ee/encounter-episode/StructureDefinition/ee-tis-encounter-day-treatment",
  "version" : "0.1.0",
  "name" : "EETISEncounterDayTreatment",
  "title" : "EE TIS Encounter Day Treatment",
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
  "description" : "A profile for day treatment encounter. (ee Päevaravi TERVISHOIUKONTAKT)",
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
    "identity" : "v2",
    "uri" : "http://hl7.org/v2",
    "name" : "HL7 V2 Mapping"
  }],
  "kind" : "resource",
  "abstract" : false,
  "type" : "Encounter",
  "baseDefinition" : "https://fhir.ee/encounter-episode/StructureDefinition/ee-tis-encounter",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "Encounter",
      "path" : "Encounter",
      "constraint" : [{
        "key" : "ee-tis-enc-5",
        "severity" : "error",
        "human" : "Ravivõimekuse periood peab jääma Tervishoiukontakti tegeliku perioodi sisse.",
        "expression" : "extension.where(url = 'https://fhir.ee/encounter-episode/StructureDefinition/ee-tis-treatment-capability').extension.where(url = 'period').value.ofType(Period).where(start < %resource.actualPeriod.start or end > %resource.actualPeriod.end).empty()",
        "source" : "https://fhir.ee/encounter-episode/StructureDefinition/ee-tis-encounter-day-treatment"
      }]
    },
    {
      "id" : "Encounter.extension",
      "path" : "Encounter.extension",
      "min" : 2
    },
    {
      "id" : "Encounter.extension:modeOfArrival",
      "path" : "Encounter.extension",
      "sliceName" : "modeOfArrival",
      "short" : "(ee Saabumise viis. Siia vaja loendit!)",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Extension",
        "profile" : ["http://hl7.org/fhir/StructureDefinition/encounter-modeOfArrival"]
      }]
    },
    {
      "id" : "Encounter.extension:responsibleUnit",
      "path" : "Encounter.extension",
      "sliceName" : "responsibleUnit",
      "short" : "(ee Vastutav struktuuriüksus)",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "Extension",
        "profile" : ["https://fhir.ee/encounter-episode/StructureDefinition/ee-tis-responsible-unit"]
      }]
    },
    {
      "id" : "Encounter.extension:treatmentCapability",
      "path" : "Encounter.extension",
      "sliceName" : "treatmentCapability",
      "short" : "(ee Ravivõimekus, kui patsient viibis ravikohal. Muutumisel lõpetatakse senine kanne ja lisatakse uus)",
      "min" : 0,
      "max" : "*",
      "type" : [{
        "code" : "Extension",
        "profile" : ["https://fhir.ee/encounter-episode/StructureDefinition/ee-tis-treatment-capability"]
      }]
    },
    {
      "id" : "Encounter.class",
      "path" : "Encounter.class",
      "short" : "(ee Tervishoiukontakti tüüp, ALATI päevaravi (FIX). Siia vaja loendit!)"
    },
    {
      "id" : "Encounter.priority",
      "path" : "Encounter.priority",
      "max" : "0"
    },
    {
      "id" : "Encounter.type",
      "path" : "Encounter.type",
      "short" : "(ee Saabumise plaanilisus: plaaniline, mitteplaaniline. Siia vaja loendit!)",
      "min" : 1,
      "max" : "1"
    },
    {
      "id" : "Encounter.basedOn",
      "path" : "Encounter.basedOn",
      "short" : "(ee Saatekirja viide. TISi-välise saatekirja korral ainult display tekst)",
      "max" : "1"
    },
    {
      "id" : "Encounter.careTeam",
      "path" : "Encounter.careTeam",
      "max" : "0"
    },
    {
      "id" : "Encounter.appointment",
      "path" : "Encounter.appointment",
      "short" : "(ee Broneeringu viide)",
      "max" : "1"
    },
    {
      "id" : "Encounter.plannedStartDate",
      "path" : "Encounter.plannedStartDate",
      "short" : "(ee Planeeritud algus)"
    },
    {
      "id" : "Encounter.plannedEndDate",
      "path" : "Encounter.plannedEndDate",
      "short" : "(ee Planeeritud lõpp)"
    },
    {
      "id" : "Encounter.admission.destination",
      "path" : "Encounter.admission.destination",
      "max" : "0"
    },
    {
      "id" : "Encounter.admission.dischargeDisposition",
      "path" : "Encounter.admission.dischargeDisposition",
      "max" : "0"
    }]
  }
}

```
