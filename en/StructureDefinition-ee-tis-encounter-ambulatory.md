This markdown file is for AI - see llms.txt

# EE TIS Encounter Ambulatory - TEHIK FHIR IG Encounter and Episode of Care v0.1.0

## Resource Profile: EE TIS Encounter Ambulatory 

**Usages:**

* This Profile is not used by any profiles in this Specification

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/ee.fhir.encounterepisode|current/StructureDefinition/StructureDefinition-ee-tis-encounter-ambulatory.json)

### Formal Views of Profile Content

 [Description Differentials, Snapshots, and other representations](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](../StructureDefinition-ee-tis-encounter-ambulatory.csv), [Excel](../StructureDefinition-ee-tis-encounter-ambulatory.xlsx), [Schematron](../StructureDefinition-ee-tis-encounter-ambulatory.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "ee-tis-encounter-ambulatory",
  "url" : "https://fhir.ee/encounter-episode/StructureDefinition/ee-tis-encounter-ambulatory",
  "version" : "0.1.0",
  "name" : "EETISEncounterAmbulatory",
  "title" : "EE TIS Encounter Ambulatory",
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
  "description" : "A profile for ambulatory encounter. (ee Ambulatoorne TERVISHOIUKONTAKT)",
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
      "path" : "Encounter"
    },
    {
      "id" : "Encounter.extension",
      "path" : "Encounter.extension",
      "min" : 3
    },
    {
      "id" : "Encounter.extension:modeOfArrival",
      "path" : "Encounter.extension",
      "sliceName" : "modeOfArrival",
      "short" : "(ee Saabumise viis. Siia vaja loendit!)",
      "min" : 1,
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
      "id" : "Encounter.class",
      "path" : "Encounter.class",
      "short" : "(ee Tervishoiukontakti tüüp, alati ambulatoorne. Siia vaja loendit!)"
    },
    {
      "id" : "Encounter.priority",
      "path" : "Encounter.priority",
      "max" : "0"
    },
    {
      "id" : "Encounter.type",
      "path" : "Encounter.type",
      "slicing" : {
        "discriminator" : [{
          "type" : "value",
          "path" : "coding.system"
        }],
        "description" : "(ee Viile eristab koodisüsteem. Nb! SYSTEM PUUDU veel!)",
        "ordered" : false,
        "rules" : "open"
      },
      "short" : "(ee Suhtlusviis ja saabumise plaanilisus)",
      "min" : 2,
      "max" : "2"
    },
    {
      "id" : "Encounter.type:communicationType",
      "path" : "Encounter.type",
      "sliceName" : "communicationType",
      "short" : "(ee Suhtlusviis: kontaktvastuvõtt, telefon, video, veebivestlus)",
      "min" : 1,
      "max" : "1",
      "binding" : {
        "extension" : [{
          "url" : "http://hl7.org/fhir/StructureDefinition/elementdefinition-bindingName",
          "valueString" : "EncounterType"
        }],
        "strength" : "example",
        "description" : "(ee Siia vaja suhtlusviisi loendit!)",
        "valueSet" : "http://hl7.org/fhir/ValueSet/encounter-type|5.0.0"
      }
    },
    {
      "id" : "Encounter.type:admissionType",
      "path" : "Encounter.type",
      "sliceName" : "admissionType",
      "short" : "(ee Saabumise plaanilisus: plaaniline, mitteplaaniline)",
      "min" : 1,
      "max" : "1",
      "binding" : {
        "extension" : [{
          "url" : "http://hl7.org/fhir/StructureDefinition/elementdefinition-bindingName",
          "valueString" : "EncounterType"
        }],
        "strength" : "example",
        "description" : "(ee Siia vaja saabumise plaanilisuse loendit!)",
        "valueSet" : "http://hl7.org/fhir/ValueSet/encounter-type|5.0.0"
      }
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
      "id" : "Encounter.participant",
      "path" : "Encounter.participant",
      "short" : "(ee Osalenud isikud, ka patsienti saatev isik)"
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
      "id" : "Encounter.admission",
      "path" : "Encounter.admission",
      "min" : 1
    },
    {
      "id" : "Encounter.admission.reAdmission",
      "path" : "Encounter.admission.reAdmission",
      "short" : "(ee Tervishoiukontakti liik: esmane või korduv. Siia vaja loendit!)",
      "min" : 1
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
    },
    {
      "id" : "Encounter.location.form",
      "path" : "Encounter.location.form",
      "short" : "(ee Toimumiskoha liik: TTO tegevuskoht, patsiendi kodu, muu. Kaugvastuvõtul ei täideta. Siia vaja loendit!)"
    }]
  }
}

```
