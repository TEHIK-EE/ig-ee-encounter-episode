This markdown file is for AI - see llms.txt

# EE TIS Encounter Ambulance - TEHIK FHIR IG Encounter and Episode of Care v0.1.0

## Resource Profile: EE TIS Encounter Ambulance 

**Usages:**

* This Profile is not used by any profiles in this Specification

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/ee.fhir.encounterepisode|current/StructureDefinition/StructureDefinition-ee-tis-encounter-ambulance.json)

### Formal Views of Profile Content

 [Description Differentials, Snapshots, and other representations](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](../StructureDefinition-ee-tis-encounter-ambulance.csv), [Excel](../StructureDefinition-ee-tis-encounter-ambulance.xlsx), [Schematron](../StructureDefinition-ee-tis-encounter-ambulance.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "ee-tis-encounter-ambulance",
  "url" : "https://fhir.ee/encounter-episode/StructureDefinition/ee-tis-encounter-ambulance",
  "version" : "0.1.0",
  "name" : "EETISEncounterAmbulance",
  "title" : "EE TIS Encounter Ambulance",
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
  "description" : "A profile for ambulance encounter. (ee Kiirabi TERVISHOIUKONTAKT)",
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
        "key" : "ee-tis-enc-6",
        "severity" : "error",
        "human" : "Kiirabi Tervishoiukontakti olek saab olla ainult aktiivne, lõpetatud või ekslikult sisestatud.",
        "expression" : "status = 'in-progress' or status = 'completed' or status = 'entered-in-error'",
        "source" : "https://fhir.ee/encounter-episode/StructureDefinition/ee-tis-encounter-ambulance"
      },
      {
        "key" : "ee-tis-enc-7",
        "severity" : "error",
        "human" : "Lõpetatud kiirabi Tervishoiukontaktil peab olema tulemus.",
        "expression" : "status = 'completed' implies admission.dischargeDisposition.exists()",
        "source" : "https://fhir.ee/encounter-episode/StructureDefinition/ee-tis-encounter-ambulance"
      }]
    },
    {
      "id" : "Encounter.extension:summary",
      "path" : "Encounter.extension",
      "sliceName" : "summary",
      "short" : "(ee NEED ei sobitu kuskile mujale (kas teha eraldi profiil?):väljakutse ajatemplid ja takistused, üleandmise aeg ja vastuvõtja, kui see ei ole haigla ravist keeldumine ja mittehospitaliseeritule antud soovitused, patsiendi identifitseerimise alus, väärtesemed, täiendav abi)"
    },
    {
      "id" : "Encounter.extension:change",
      "path" : "Encounter.extension",
      "sliceName" : "change",
      "short" : "(ee Kes muutis ja millal)"
    },
    {
      "id" : "Encounter.identifier:ttoLocalIdentifier",
      "path" : "Encounter.identifier",
      "sliceName" : "ttoLocalIdentifier",
      "short" : "(ee Kiirabikaardi number)"
    },
    {
      "id" : "Encounter.status",
      "path" : "Encounter.status",
      "short" : "(ee Tervishoiukontakti elutsükli olek. Kiirabil ainult in-progress, completed ja entered-in-error)"
    },
    {
      "id" : "Encounter.class",
      "path" : "Encounter.class",
      "short" : "(ee Tervishoiukontakti tüüp, alati kiirabi. Siia vaja loendit!)"
    },
    {
      "id" : "Encounter.priority",
      "path" : "Encounter.priority",
      "max" : "0"
    },
    {
      "id" : "Encounter.type",
      "path" : "Encounter.type",
      "short" : "(ee Kiirabibrigaadi tüüp: õebrigaad, arstibrigaad, reanimobiilibrigaad või erivorm. Siia vaja loendit!)",
      "min" : 1,
      "max" : "1"
    },
    {
      "id" : "Encounter.basedOn",
      "path" : "Encounter.basedOn",
      "max" : "0"
    },
    {
      "id" : "Encounter.careTeam",
      "path" : "Encounter.careTeam",
      "short" : "(ee Kiirabibrigaad)",
      "min" : 1,
      "max" : "1"
    },
    {
      "id" : "Encounter.careTeam.display",
      "path" : "Encounter.careTeam.display",
      "short" : "(ee Kiirabibrigaadi kutsung)",
      "min" : 1
    },
    {
      "id" : "Encounter.participant",
      "path" : "Encounter.participant",
      "short" : "(ee Brigaadi liikmed ja patsiendiga seotud kontaktisikud)"
    },
    {
      "id" : "Encounter.participant.type",
      "path" : "Encounter.participant.type",
      "short" : "(ee Osaleja roll, brigaadil nt juhtiv, teine või kolmas liige. Tervishoiutöötajal kohustuslik. Siia vaja loendit!)"
    },
    {
      "id" : "Encounter.appointment",
      "path" : "Encounter.appointment",
      "max" : "0"
    },
    {
      "id" : "Encounter.actualPeriod.start",
      "path" : "Encounter.actualPeriod.start",
      "short" : "(ee Tegelik algus, võib vastata sündmuskohale jõudmise ajale. Kohustuslik, kui status=in-progress või completed)"
    },
    {
      "id" : "Encounter.actualPeriod.end",
      "path" : "Encounter.actualPeriod.end",
      "short" : "(ee Tegelik lõpp, võib vastata brigaadi vabanemise ajale. Kohustuslik, kui status=completed)"
    },
    {
      "id" : "Encounter.plannedStartDate",
      "path" : "Encounter.plannedStartDate",
      "max" : "0"
    },
    {
      "id" : "Encounter.plannedEndDate",
      "path" : "Encounter.plannedEndDate",
      "max" : "0"
    },
    {
      "id" : "Encounter.reason",
      "path" : "Encounter.reason",
      "short" : "(ee Väljakutse algne põhjus, kliinilise hindamise põhjus ja Häirekeskuse tüüpjuhtum, igaüks eraldi kandena)"
    },
    {
      "id" : "Encounter.reason.use",
      "path" : "Encounter.reason.use",
      "short" : "(ee Näitab, millise põhjusega on tegu: väljakutse algne põhjus, kliinilise hindamise põhjus või tüüpjuhtum. Siia vaja loendit!)",
      "min" : 1,
      "max" : "1"
    },
    {
      "id" : "Encounter.reason.value",
      "path" : "Encounter.reason.value",
      "short" : "(ee Algne põhjus vabatekstina, kliinilise hindamise põhjus viite, RHK-10 koodi või vabatekstina, tüüpjuhtum koodina. Siia vaja loendit!)"
    },
    {
      "id" : "Encounter.admission",
      "path" : "Encounter.admission",
      "short" : "(ee Kiirabi kontakti lõppemise andmed)"
    },
    {
      "id" : "Encounter.admission.reAdmission",
      "path" : "Encounter.admission.reAdmission",
      "max" : "0"
    },
    {
      "id" : "Encounter.admission.destination",
      "path" : "Encounter.admission.destination",
      "short" : "(ee Haigla, kuhu patsient viidi)",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://fhir.ee/spd/StructureDefinition/ee-spd-organization"]
      }]
    },
    {
      "id" : "Encounter.admission.dischargeDisposition",
      "path" : "Encounter.admission.dischargeDisposition",
      "short" : "(ee Tervishoiukontakti tulemus: hospitaliseerimine, üleandmine (politseile, kiirabile, kellelegi teisele), surm. Kohustuslik, kui status=completed. Siia vaja loendit!)"
    },
    {
      "id" : "Encounter.location",
      "path" : "Encounter.location",
      "short" : "(ee Väljakutse sündmuskoht)"
    },
    {
      "id" : "Encounter.location.location",
      "path" : "Encounter.location.location",
      "short" : "(ee Viide sündmuskohale. Aadress, teejuhised ja GPS-koordinaadid on Location ressursis)"
    }]
  }
}

```
