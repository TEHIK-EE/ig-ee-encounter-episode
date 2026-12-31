Profile: EETISEncounterAmbulatory
Parent: EETISEncounter
Id: ee-tis-encounter-ambulatory
Title: "EE TIS Encounter Ambulatory"
Description: "A profile for ambulatory encounter. (ee Ambulatoorne TERVISHOIUKONTAKT)"
* extension contains
    http://hl7.org/fhir/StructureDefinition/encounter-modeOfArrival named modeOfArrival 1..1 and
    ExtensionEETISResponsibleUnit named responsibleUnit 1..1
* extension[modeOfArrival] ^short = "(ee Saabumise viis. Siia vaja loendit!)"
* extension[responsibleUnit] ^short = "(ee Vastutav struktuuriüksus)"
* class ^short = "(ee Tervishoiukontakti tüüp, alati ambulatoorne. Siia vaja loendit!)"
* priority 0..0
* type 2..2
* type ^short = "(ee Suhtlusviis ja saabumise plaanilisus)"
* type ^slicing.discriminator.type = #value
* type ^slicing.discriminator.path = "coding.system"
* type ^slicing.rules = #open
* type ^slicing.description = "(ee Viile eristab koodisüsteem. Nb! SYSTEM PUUDU veel!)"
* type ^slicing.ordered = false
* type contains
    communicationType 1..1 and
    admissionType 1..1
* type[communicationType] ^short = "(ee Suhtlusviis: kontaktvastuvõtt, telefon, video, veebivestlus)"
* type[communicationType] ^binding.description = "(ee Siia vaja suhtlusviisi loendit!)"
* type[admissionType] ^short = "(ee Saabumise plaanilisus: plaaniline, mitteplaaniline)"
* type[admissionType] ^binding.description = "(ee Siia vaja saabumise plaanilisuse loendit!)"
* basedOn 0..1
* basedOn ^short = "(ee Saatekirja viide. TISi-välise saatekirja korral ainult display tekst)"
* appointment 0..1
* appointment ^short = "(ee Broneeringu viide)"
* plannedStartDate ^short = "(ee Planeeritud algus)"
* plannedEndDate ^short = "(ee Planeeritud lõpp)"
* participant ^short = "(ee Osalenud isikud, ka patsienti saatev isik)"
* admission 1..1
* admission.reAdmission 1..1
* admission.reAdmission ^short = "(ee Tervishoiukontakti liik: esmane või korduv. Siia vaja loendit!)"
* admission.dischargeDisposition 0..0
* admission.destination 0..0
* location.form ^short = "(ee Toimumiskoha liik: TTO tegevuskoht, patsiendi kodu, muu. Kaugvastuvõtul ei täideta. Siia vaja loendit!)"
* careTeam 0..0