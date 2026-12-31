Profile: EETISEncounterEmergency
Parent: EETISEncounter
Id: ee-tis-encounter-emergency
Title: "EE TIS Encounter Emergency"
Description: "A profile for emergency department encounter. (ee EMO TERVISHOIUKONTAKT)"
* extension contains
    $arrival-mode named modeOfArrival 1..1 and
    ExtensionEETISResponsibleUnit named responsibleUnit 1..1 and
    ExtensionEETISTreatmentCapability named treatmentCapability 0..*
* extension[modeOfArrival] ^short = "(ee Saabumise viis. Siia vaja loendit!)"
* extension[responsibleUnit] ^short = "(ee Vastutav struktuuriüksus)"
* extension[treatmentCapability] ^short = "(ee Ravivõimekus, kui patsient viibis ravikohal. Muutumisel lõpetatakse senine kanne ja lisatakse uus)"
* class ^short = "(ee Tervishoiukontakti tüüp, alati EMO. Ei muutu ka hospitaliseerimisel. Siia vaja loendit!)"
* priority 0..1
* priority ^short = "(ee Triaaži tulemus: punane, oranž, kollane, roheline, sinine. Siia vaja loendit!)"
* careTeam 0..0
* type 1..1
* type ^short = "(ee Saabumise plaanilisus: üldjuhul mitteplaaniline, tagasikutsumisel plaaniline. Siia vaja loendit!)"
* basedOn 0..1
//* basedOn only Reference(ServiceRequest)
* basedOn ^short = "(ee Saatekirja viide. TISi-välise saatekirja korral ainult display tekst)"
* appointment 0..0
* plannedStartDate 0..0
* plannedEndDate 0..0
* admission.dischargeDisposition 0..0
* admission.destination 0..0

* obeys ee-tis-enc-5
