Profile: EETISEncounterInpatient
Parent: EETISEncounter
Id: ee-tis-encounter-inpatient
Title: "EE TIS Encounter Inpatient"
Description: "A profile for inpatient/stationary encounter. (ee Statsionaarne TERVISHOIUKONTAKT)"
* extension contains
    $arrival-mode named modeOfArrival 0..1 and
    ExtensionEETISResponsibleUnit named responsibleUnit 1..1 and
    ExtensionEETISTreatmentCapability named treatmentCapability 1..*
* extension[modeOfArrival] ^short = "(ee Saabumise viis. Siia vaja loendit!)"
* extension[responsibleUnit] ^short = "(ee Vastutav struktuuriüksus)"
* extension[treatmentCapability] ^short = "(ee Ravivõimekus (endine VOODIPROFIIL). Muutumisel lõpetatakse senine kanne ja lisatakse uus)"
* class ^short = "(ee Tervishoiukontakti tüüp, alati statsionaarne. Siia vaja loendit!)"
* priority 0..0
* type 1..1
* type ^short = "(ee Saabumise plaanilisus: plaaniline, mitteplaaniline. Siia vaja loendit!)"
* basedOn 0..1
//* basedOn only Reference(ServiceRequest)
* basedOn ^short = "(ee Saatekirja viide. TISi-välise saatekirja korral ainult display tekst)"
* appointment 0..1
* appointment ^short = "(ee Broneeringu viide)"
* plannedStartDate ^short = "(ee Planeeritud algus)"
* plannedEndDate ^short = "(ee Planeeritud lõpp)"
* careTeam 0..0
//* admission.dischargeDisposition ^short = "(ee Haiglaravi lõppemise tulemus: suunamise või suundumise tüüp, täpsustus vabatekstina text väljal. Täidetakse Juhtumi viimasel statsionaarsel kontaktil. Siia vaja loendit!)"
* obeys ee-tis-enc-5
