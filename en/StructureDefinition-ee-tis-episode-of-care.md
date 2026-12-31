This markdown file is for AI - see llms.txt

# EE TIS Episode of Care - TEHIK FHIR IG Encounter and Episode of Care v0.1.0

## Resource Profile: EE TIS Episode of Care 

**Usages:**

* Derived from this Profile: [EE TIS Episode of Care Ambulance](StructureDefinition-ee-tis-episode-of-care-ambulance.md), [EE TIS Episode of Care Day Treatment](StructureDefinition-ee-tis-episode-of-care-day-treatment.md) and [EE TIS Episode of Care Inpatient](StructureDefinition-ee-tis-episode-of-care-inpatient.md)
* Use this Profile: [Loogiline mudel. Tervishoiukontakt. TEST](StructureDefinition-EETISEncounterLM.md)
* Refer to this Profile: [EE TIS Encounter](StructureDefinition-ee-tis-encounter.md) and [Provenance: EE TIS Muudatuse tegija](StructureDefinition-ee-tis-provenance.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/ee.fhir.encounterepisode|current/StructureDefinition/StructureDefinition-ee-tis-episode-of-care.json)

### Formal Views of Profile Content

 [Description Differentials, Snapshots, and other representations](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](../StructureDefinition-ee-tis-episode-of-care.csv), [Excel](../StructureDefinition-ee-tis-episode-of-care.xlsx), [Schematron](../StructureDefinition-ee-tis-episode-of-care.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "ee-tis-episode-of-care",
  "url" : "https://fhir.ee/encounter-episode/StructureDefinition/ee-tis-episode-of-care",
  "version" : "0.1.0",
  "name" : "EETISEpisodeOfCare",
  "title" : "EE TIS Episode of Care",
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
  "description" : "A profile for universal Episode of Care AND ambulatory episode. (ee JUHTUM ehk raviepisood. Kasutada ka ambulatoorse juhtumi puhul seda profiili.)",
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
  "baseDefinition" : "https://fhir.ee/base/StructureDefinition/ee-episode-of-care",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "EpisodeOfCare.meta.versionId",
      "path" : "EpisodeOfCare.meta.versionId",
      "short" : "versiooni identifikaator. Automaatne versiooninumber, mis muutub iga andmekirje muudatusega (nt staatus, kuupäev, jne). "
    },
    {
      "id" : "EpisodeOfCare.extension",
      "path" : "EpisodeOfCare.extension",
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
      "id" : "EpisodeOfCare.extension:change",
      "path" : "EpisodeOfCare.extension",
      "sliceName" : "change",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "Extension",
        "profile" : ["https://fhir.ee/encounter-episode/StructureDefinition/ee-tis-change"]
      }]
    },
    {
      "id" : "EpisodeOfCare.identifier",
      "path" : "EpisodeOfCare.identifier",
      "slicing" : {
        "discriminator" : [{
          "type" : "value",
          "path" : "system"
        }],
        "description" : "When there is a need for local identifier and overall identifier, different systems must be used. (ee Unikaalne identifikaator TIS-is. Luuakse automaatselt ja jääb püsima kogu elutsükli jooksul. Nb! SYSTEM PUUDU veel!)",
        "ordered" : false,
        "rules" : "open"
      },
      "short" : "Identifier. (ee Unikaalne identifikaator, mis määratleb konkreetse juhtumi. Luuakse automaatselt ja jääb püsima kogu elutsükli jooksul.)",
      "min" : 1
    },
    {
      "id" : "EpisodeOfCare.identifier:ttoLocalIdentifier",
      "path" : "EpisodeOfCare.identifier",
      "sliceName" : "ttoLocalIdentifier",
      "min" : 1,
      "max" : "1"
    },
    {
      "id" : "EpisodeOfCare.identifier:crossTtoIdentifier",
      "path" : "EpisodeOfCare.identifier",
      "sliceName" : "crossTtoIdentifier",
      "min" : 0,
      "max" : "1"
    },
    {
      "id" : "EpisodeOfCare.status",
      "path" : "EpisodeOfCare.status",
      "short" : "(ee Juhtumi elutsükli olek. Näitab episoodi hetkeolekut ehk millises olekutsüklis see parajasti on. Kohustuslik väli.HL7 LOENDi tõlge?)"
    },
    {
      "id" : "EpisodeOfCare.statusHistory",
      "path" : "EpisodeOfCare.statusHistory",
      "short" : "(ee Loetleb varasemad olekud koos ajavahemikega, mil need kehtisid. Tekib süsteemis automaatselt muudatuste põhjal.)",
      "max" : "0"
    },
    {
      "id" : "EpisodeOfCare.statusHistory.status",
      "path" : "EpisodeOfCare.statusHistory.status",
      "short" : "Varasem juhtumi olek. Sama loend nagu juhtumi staatusel"
    },
    {
      "id" : "EpisodeOfCare.statusHistory.period",
      "path" : "EpisodeOfCare.statusHistory.period",
      "short" : "Varasema juhtumi oleku periood (alguse ja lõpu kuupäev ning kellaajad.)"
    },
    {
      "id" : "EpisodeOfCare.type",
      "path" : "EpisodeOfCare.type",
      "short" : "(ee Juhtumi tüüp. ambulatoorne, statsionaarne, päevaravi, kiirabi. NB! LOEND ja fix väärtus per profiil?)",
      "min" : 1,
      "max" : "1"
    },
    {
      "id" : "EpisodeOfCare.reason",
      "path" : "EpisodeOfCare.reason",
      "short" : "(ee Põhjuseks võib olla näiteks sümptom, diagnoositud või kahtlustatav terviseseisund, kliiniline leid, kavandatud tervishoiuprotseduur või muu asjaolu, näiteks liiklusõnnetus või juhiloa saamiseks tehtav tervisekontroll.)"
    },
    {
      "id" : "EpisodeOfCare.reason.use",
      "path" : "EpisodeOfCare.reason.use",
      "short" : "Määratleb põhjuse kasutusotstarbe, st millist rolli konkreetne põhjus juhtumis täidab."
    },
    {
      "id" : "EpisodeOfCare.reason.value",
      "path" : "EpisodeOfCare.reason.value",
      "short" : "(ee RHK-10 kood asjaolu kohta, mis ei eelda eraldi diagnoosikannet. VÕI Viide muule asjakohasele kliinilisele teabele (nt kliiniline leid, kavandatud protseduur). Binding vaja teha!)"
    },
    {
      "id" : "EpisodeOfCare.reason.value.concept.text",
      "path" : "EpisodeOfCare.reason.value.concept.text",
      "short" : "(ee Juhtumi põhjus vabatekstina, kui muu esitusviis ei sobi.)"
    },
    {
      "id" : "EpisodeOfCare.reason.value.reference",
      "path" : "EpisodeOfCare.reason.value.reference",
      "short" : "(ee Viide diagnoosiregistri asjakohase diagnoosikande konkreetsele versioonile.)"
    },
    {
      "id" : "EpisodeOfCare.diagnosis",
      "path" : "EpisodeOfCare.diagnosis",
      "short" : "(ee Loetleb diagnoosid või seisundid, mis on juhtumiga seotud.)"
    },
    {
      "id" : "EpisodeOfCare.diagnosis.condition",
      "path" : "EpisodeOfCare.diagnosis.condition",
      "short" : "(Viited diagnoosiregistri diagnoosikannete konkreetsetele versioonidele koos diagnoosirollidega.)",
      "min" : 1,
      "max" : "1"
    },
    {
      "id" : "EpisodeOfCare.diagnosis.use",
      "path" : "EpisodeOfCare.diagnosis.use",
      "short" : "(ee Viidatud diagnoosi roll Juhtumi kontekstis (nt põhi või kaasuv diagnoos). LOEND!)",
      "min" : 1
    },
    {
      "id" : "EpisodeOfCare.patient",
      "path" : "EpisodeOfCare.patient",
      "short" : "(ee Nb! Siin on üldine abstraktne MPI patient, juhul kui on ka muid patient viiteid vaja kasutada nt anonüümne vms)",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://fhir.ee/mpi/StructureDefinition/ee-mpi-patient"]
      }]
    },
    {
      "id" : "EpisodeOfCare.managingOrganization",
      "path" : "EpisodeOfCare.managingOrganization",
      "min" : 1,
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://fhir.ee/spd/StructureDefinition/ee-spd-organization"]
      }]
    },
    {
      "id" : "EpisodeOfCare.period",
      "path" : "EpisodeOfCare.period",
      "short" : "(ee Määratleb juhtumi alguse ja lõpu kuupäeva ning kellaaja. Vajalik kestvuse ja aruandluse jaoks. PLANEERITUD periood - kas võiks kombineerida status:planned+period? Kas neid on vaja samaaegselt näha? )"
    },
    {
      "id" : "EpisodeOfCare.period.start",
      "path" : "EpisodeOfCare.period.start",
      "min" : 1
    },
    {
      "id" : "EpisodeOfCare.period.end",
      "path" : "EpisodeOfCare.period.end",
      "short" : "(ee Kohustuslik, kui status=finished, vaja invarianti?)"
    },
    {
      "id" : "EpisodeOfCare.referralRequest",
      "path" : "EpisodeOfCare.referralRequest",
      "max" : "0"
    },
    {
      "id" : "EpisodeOfCare.careManager",
      "path" : "EpisodeOfCare.careManager",
      "short" : "(ee Kas siin on siis selle isiku viide, kes esimesena juhtumi tekitab? Muutja Provenance või extensioni kaudu?)",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://fhir.ee/spd/StructureDefinition/ee-spd-practitioner",
        "https://fhir.ee/spd/StructureDefinition/ee-spd-practitioner-role"]
      }]
    },
    {
      "id" : "EpisodeOfCare.careTeam",
      "path" : "EpisodeOfCare.careTeam",
      "max" : "0"
    },
    {
      "id" : "EpisodeOfCare.account",
      "path" : "EpisodeOfCare.account",
      "max" : "0"
    }]
  }
}

```
