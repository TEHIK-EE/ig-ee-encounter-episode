Profile: EETISEncounterDayTreatment
Parent: EETISEncounter
Id: ee-tis-encounter-day-treatment
Title: "EE TIS Encounter Day Treatment"
Description: "A profile for day treatment encounter. (ee Päevaravi TERVISHOIUKONTAKT)"
* extension contains
    $arrival-mode named modeOfArrival 0..1 and
    ExtensionEETISResponsibleUnit named responsibleUnit 1..1 and
    ExtensionEETISTreatmentCapability named treatmentCapability 0..*
* extension[modeOfArrival] ^short = "(ee Saabumise viis. Siia vaja loendit!)"
* extension[responsibleUnit] ^short = "(ee Vastutav struktuuriüksus)"
* extension[treatmentCapability] ^short = "(ee Ravivõimekus, kui patsient viibis ravikohal. Muutumisel lõpetatakse senine kanne ja lisatakse uus)"
* class ^short = "(ee Tervishoiukontakti tüüp, ALATI päevaravi (FIX). Siia vaja loendit!)"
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
* admission.dischargeDisposition 0..0
* admission.destination 0..0
* careTeam 0..0

* obeys ee-tis-enc-5
