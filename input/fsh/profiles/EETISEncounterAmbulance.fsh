Profile: EETISEncounterAmbulance
Parent: EETISEncounter
Id: ee-tis-encounter-ambulance
Title: "EE TIS Encounter Ambulance"
Description: "A profile for ambulance encounter. (ee Kiirabi TERVISHOIUKONTAKT)"
* extension[summary] ^short = "(ee NEED ei sobitu kuskile mujale (kas teha eraldi profiil?):väljakutse ajatemplid ja takistused, üleandmise aeg ja vastuvõtja, kui see ei ole haigla ravist keeldumine ja mittehospitaliseeritule antud soovitused, patsiendi identifitseerimise alus, väärtesemed, täiendav abi)"
* extension[change] ^short = "(ee Kes muutis ja millal)"
* identifier[ttoLocalIdentifier] ^short = "(ee Kiirabikaardi number)"
* status ^short = "(ee Tervishoiukontakti elutsükli olek. Kiirabil ainult in-progress, completed ja entered-in-error)"
* class ^short = "(ee Tervishoiukontakti tüüp, alati kiirabi. Siia vaja loendit!)"
* priority 0..0
* type 1..1
* type ^short = "(ee Kiirabibrigaadi tüüp: õebrigaad, arstibrigaad, reanimobiilibrigaad või erivorm. Siia vaja loendit!)"
* careTeam 1..1
* careTeam ^short = "(ee Kiirabibrigaad)"
* careTeam.display 1..1
* careTeam.display ^short = "(ee Kiirabibrigaadi kutsung)"
* basedOn 0..0
* appointment 0..0
* plannedStartDate 0..0
* plannedEndDate 0..0
* participant ^short = "(ee Brigaadi liikmed ja patsiendiga seotud kontaktisikud)"
* participant.type ^short = "(ee Osaleja roll, brigaadil nt juhtiv, teine või kolmas liige. Tervishoiutöötajal kohustuslik. Siia vaja loendit!)"
* actualPeriod.start ^short = "(ee Tegelik algus, võib vastata sündmuskohale jõudmise ajale. Kohustuslik, kui status=in-progress või completed)"
* actualPeriod.end ^short = "(ee Tegelik lõpp, võib vastata brigaadi vabanemise ajale. Kohustuslik, kui status=completed)"
* reason ^short = "(ee Väljakutse algne põhjus, kliinilise hindamise põhjus ja Häirekeskuse tüüpjuhtum, igaüks eraldi kandena)"
* reason.use 1..1
* reason.use ^short = "(ee Näitab, millise põhjusega on tegu: väljakutse algne põhjus, kliinilise hindamise põhjus või tüüpjuhtum. Siia vaja loendit!)"
* reason.value ^short = "(ee Algne põhjus vabatekstina, kliinilise hindamise põhjus viite, RHK-10 koodi või vabatekstina, tüüpjuhtum koodina. Siia vaja loendit!)"
* admission ^short = "(ee Kiirabi kontakti lõppemise andmed)"
* admission.reAdmission 0..0
* admission.dischargeDisposition ^short = "(ee Tervishoiukontakti tulemus: hospitaliseerimine, üleandmine (politseile, kiirabile, kellelegi teisele), surm. Kohustuslik, kui status=completed. Siia vaja loendit!)"
* admission.destination only Reference(EEBaseOrganization)
* admission.destination ^short = "(ee Haigla, kuhu patsient viidi)"
* location ^short = "(ee Väljakutse sündmuskoht)"
* location.location ^short = "(ee Viide sündmuskohale. Aadress, teejuhised ja GPS-koordinaadid on Location ressursis)"

* obeys ee-tis-enc-6 and ee-tis-enc-7
