This markdown file is for AI - see llms.txt

# EE TIS Encounter - TEHIK FHIR IG Encounter and Episode of Care v0.1.0

## Resource Profile: EE TIS Encounter 

**Usages:**

* Derived from this Profile: [EE TIS Encounter Ambulance](StructureDefinition-ee-tis-encounter-ambulance.md), [EE TIS Encounter Ambulatory](StructureDefinition-ee-tis-encounter-ambulatory.md), [EE TIS Encounter Day Treatment](StructureDefinition-ee-tis-encounter-day-treatment.md), [EE TIS Encounter Emergency](StructureDefinition-ee-tis-encounter-emergency.md) and [EE TIS Encounter Inpatient](StructureDefinition-ee-tis-encounter-inpatient.md)
* Refer to this Profile: [Provenance: EE TIS Muudatuse tegija](StructureDefinition-ee-tis-provenance.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/ee.fhir.encounterepisode|current/StructureDefinition/StructureDefinition-ee-tis-encounter.json)

### Formal Views of Profile Content

 [Description Differentials, Snapshots, and other representations](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](../StructureDefinition-ee-tis-encounter.csv), [Excel](../StructureDefinition-ee-tis-encounter.xlsx), [Schematron](../StructureDefinition-ee-tis-encounter.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "ee-tis-encounter",
  "url" : "https://fhir.ee/encounter-episode/StructureDefinition/ee-tis-encounter",
  "version" : "0.1.0",
  "name" : "EETISEncounter",
  "title" : "EE TIS Encounter",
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
  "description" : "A profile for basic encounter. (ee TERVISHOIUKONTAKT)",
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
  "baseDefinition" : "https://fhir.ee/base/StructureDefinition/ee-encounter",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "Encounter",
      "path" : "Encounter",
      "constraint" : [{
        "key" : "ee-tis-enc-1",
        "severity" : "error",
        "human" : "Aktiivsel ja lõpetatud Tervishoiukontaktil peab olema tegeliku perioodi algus.",
        "expression" : "(status = 'in-progress' or status = 'completed') implies actualPeriod.start.exists()",
        "source" : "https://fhir.ee/encounter-episode/StructureDefinition/ee-tis-encounter"
      },
      {
        "key" : "ee-tis-enc-2",
        "severity" : "error",
        "human" : "Lõpetatud Tervishoiukontaktil peab olema tegeliku perioodi lõpp.",
        "expression" : "status = 'completed' implies actualPeriod.end.exists()",
        "source" : "https://fhir.ee/encounter-episode/StructureDefinition/ee-tis-encounter"
      },
      {
        "key" : "ee-tis-enc-3",
        "severity" : "error",
        "human" : "Tervishoiutöötajast osalejal peab olema roll.",
        "expression" : "type.exists() or actor.reference.contains('RelatedPerson/')",
        "source" : "https://fhir.ee/encounter-episode/StructureDefinition/ee-tis-encounter"
      },
      {
        "key" : "ee-tis-enc-4",
        "severity" : "error",
        "human" : "Osaleja periood peab jääma Tervishoiukontakti tegeliku perioodi sisse.",
        "expression" : "participant.where(period.start < %resource.actualPeriod.start or period.end > %resource.actualPeriod.end).empty()",
        "source" : "https://fhir.ee/encounter-episode/StructureDefinition/ee-tis-encounter"
      }]
    },
    {
      "id" : "Encounter.meta.versionId",
      "path" : "Encounter.meta.versionId",
      "short" : "(ee Versiooni number. Tekib TIS-is automaatselt iga muudatusega)"
    },
    {
      "id" : "Encounter.extension",
      "path" : "Encounter.extension",
      "slicing" : {
        "discriminator" : [{
          "type" : "value",
          "path" : "url"
        }],
        "ordered" : false,
        "rules" : "open"
      },
      "min" : 1
    },
    {
      "id" : "Encounter.extension:summary",
      "path" : "Encounter.extension",
      "sliceName" : "summary",
      "short" : "(ee Vabatekstiline kokkuvõte ravist)",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Extension",
        "profile" : ["https://fhir.ee/encounter-episode/StructureDefinition/ee-tis-summary"]
      }]
    },
    {
      "id" : "Encounter.extension:change",
      "path" : "Encounter.extension",
      "sliceName" : "change",
      "short" : "(ee Muudatuse tegija ja muutmise aeg)",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "Extension",
        "profile" : ["https://fhir.ee/encounter-episode/StructureDefinition/ee-tis-change"]
      }]
    },
    {
      "id" : "Encounter.identifier",
      "path" : "Encounter.identifier",
      "slicing" : {
        "discriminator" : [{
          "type" : "value",
          "path" : "system"
        }],
        "description" : "When there is a need for local identifier and across systems identifier, different systems must be used. (ee Nb! SYSTEM PUUDU veel!)",
        "ordered" : false,
        "rules" : "open"
      },
      "short" : "(ee Tervishoiukontakti identifikaatorid)",
      "min" : 1
    },
    {
      "id" : "Encounter.identifier:ttoLocalIdentifier",
      "path" : "Encounter.identifier",
      "sliceName" : "ttoLocalIdentifier",
      "short" : "(ee TTO infosüsteemi identifikaator)",
      "min" : 1,
      "max" : "1"
    },
    {
      "id" : "Encounter.identifier:crossTtoIdentifier",
      "path" : "Encounter.identifier",
      "sliceName" : "crossTtoIdentifier",
      "short" : "(ee Keskne identifikaator, tekib TIS-is)",
      "min" : 0,
      "max" : "1"
    },
    {
      "id" : "Encounter.status",
      "path" : "Encounter.status",
      "short" : "(ee Tervishoiukontakti elutsükli olek. Kasutusel planned, in-progress, completed, cancelled ja entered-in-error)"
    },
    {
      "id" : "Encounter.class",
      "path" : "Encounter.class",
      "short" : "(ee Tervishoiukontakti tüüp: ambulatoorne, statsionaarne, päevaravi, EMO, kiirabi. Siia vaja loendit!)",
      "min" : 1,
      "max" : "1"
    },
    {
      "id" : "Encounter.serviceType",
      "path" : "Encounter.serviceType",
      "short" : "(ee Osutatud tervishoiuteenus. Siia vaja loendit!)"
    },
    {
      "id" : "Encounter.subject",
      "path" : "Encounter.subject",
      "short" : "(ee Patsient MPI-ist, ka tundmatu või anonüümne.)",
      "min" : 1,
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://fhir.ee/mpi/StructureDefinition/ee-mpi-patient"]
      }]
    },
    {
      "id" : "Encounter.subjectStatus",
      "path" : "Encounter.subjectStatus",
      "max" : "0"
    },
    {
      "id" : "Encounter.episodeOfCare",
      "path" : "Encounter.episodeOfCare",
      "short" : "(ee Juhtum, mille alla Tervishoiukontakt kuulub)",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://fhir.ee/encounter-episode/StructureDefinition/ee-tis-episode-of-care"]
      }]
    },
    {
      "id" : "Encounter.careTeam",
      "path" : "Encounter.careTeam",
      "short" : "(ee Vaja Kiirabi profiilis, teistes mitte.)"
    },
    {
      "id" : "Encounter.serviceProvider",
      "path" : "Encounter.serviceProvider",
      "short" : "(ee Haldav TTO. Peab olema sama mis Juhtumil managingOrganization)",
      "min" : 1,
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://fhir.ee/spd/StructureDefinition/ee-spd-organization"]
      }]
    },
    {
      "id" : "Encounter.participant",
      "path" : "Encounter.participant",
      "short" : "(ee Tervishoiukontaktis osalenud isikud. Nt tõlk.)"
    },
    {
      "id" : "Encounter.participant.type",
      "path" : "Encounter.participant.type",
      "short" : "(ee Osaleja roll. Tervishoiutöötajal kohustuslik. Siia vaja loendit!)",
      "max" : "1"
    },
    {
      "id" : "Encounter.participant.period",
      "path" : "Encounter.participant.period",
      "short" : "(ee Osalemise periood)"
    },
    {
      "id" : "Encounter.participant.actor",
      "path" : "Encounter.participant.actor",
      "short" : "(ee Viide osalejale)",
      "min" : 1,
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://fhir.ee/spd/StructureDefinition/ee-spd-practitioner",
        "https://fhir.ee/spd/StructureDefinition/ee-spd-practitioner-role",
        "https://fhir.ee/base/StructureDefinition/ee-related-person"]
      }]
    },
    {
      "id" : "Encounter.virtualService",
      "path" : "Encounter.virtualService",
      "max" : "0"
    },
    {
      "id" : "Encounter.actualPeriod",
      "path" : "Encounter.actualPeriod",
      "short" : "(ee Tegelik periood)"
    },
    {
      "id" : "Encounter.actualPeriod.start",
      "path" : "Encounter.actualPeriod.start",
      "short" : "(ee Tegelik algus. Kohustuslik, kui status=in-progress või completed)"
    },
    {
      "id" : "Encounter.actualPeriod.end",
      "path" : "Encounter.actualPeriod.end",
      "short" : "(ee Tegelik lõpp. Kohustuslik, kui status=completed)"
    },
    {
      "id" : "Encounter.length",
      "path" : "Encounter.length",
      "max" : "0"
    },
    {
      "id" : "Encounter.reason",
      "path" : "Encounter.reason",
      "short" : "(ee Tervishoiukontakti põhjus)"
    },
    {
      "id" : "Encounter.reason.use",
      "path" : "Encounter.reason.use",
      "short" : "(ee Põhjuse kasutusotstarve)"
    },
    {
      "id" : "Encounter.reason.value",
      "path" : "Encounter.reason.value",
      "short" : "(ee RHK-10 kood, viide kliinilisele teabele või vabatekst. Siia vaja loendit!)"
    },
    {
      "id" : "Encounter.diagnosis",
      "path" : "Encounter.diagnosis",
      "short" : "(ee Tervishoiukontaktiga seotud diagnoosid. NB! Eraldi teenus)"
    },
    {
      "id" : "Encounter.diagnosis.condition",
      "path" : "Encounter.diagnosis.condition",
      "short" : "(ee Viide diagnoosikande konkreetsele versioonile)",
      "min" : 1,
      "max" : "1"
    },
    {
      "id" : "Encounter.diagnosis.use",
      "path" : "Encounter.diagnosis.use",
      "short" : "(ee Diagnoosi roll, nt põhi või kaasuv. Siia vaja loendit!)",
      "min" : 1,
      "max" : "1"
    },
    {
      "id" : "Encounter.account",
      "path" : "Encounter.account",
      "max" : "0"
    },
    {
      "id" : "Encounter.dietPreference",
      "path" : "Encounter.dietPreference",
      "max" : "0"
    },
    {
      "id" : "Encounter.specialArrangement",
      "path" : "Encounter.specialArrangement",
      "max" : "0"
    },
    {
      "id" : "Encounter.specialCourtesy",
      "path" : "Encounter.specialCourtesy",
      "max" : "0"
    },
    {
      "id" : "Encounter.admission",
      "path" : "Encounter.admission",
      "short" : "(ee Vastuvõtu ja lahkumise andmed, ka ambulatoorsel visiidil)"
    },
    {
      "id" : "Encounter.admission.reAdmission",
      "path" : "Encounter.admission.reAdmission",
      "short" : "(ee Tervishoiukontakti liik: esmane või korduv visiit, statsionaaris korduv hospitaliseerimine. Siia vaja loendit!)"
    },
    {
      "id" : "Encounter.admission.destination",
      "path" : "Encounter.admission.destination",
      "short" : "(ee TTO, kuhu patsient suunati)"
    },
    {
      "id" : "Encounter.admission.dischargeDisposition",
      "path" : "Encounter.admission.dischargeDisposition",
      "short" : "(ee Haiglaravi lõppemise tulemus: suunamise või suundumise tüüp, täpsustus vabatekstina text väljal. Siia vaja loendit!)"
    },
    {
      "id" : "Encounter.location",
      "path" : "Encounter.location",
      "short" : "(ee Füüsiline toimumiskoht. Viide POLE SPD, sest nt kiirabil võib olla toimumiskohaks patsiendi kodu, mida pole SPD-s)",
      "max" : "1"
    },
    {
      "id" : "Encounter.location.location",
      "path" : "Encounter.location.location",
      "short" : "(ee Viide toimumiskohale, aadress on Location ressursis)"
    }]
  }
}

```
