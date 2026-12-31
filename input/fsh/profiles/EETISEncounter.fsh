Profile: EETISEncounter
Parent: EEBaseEncounter
Id: ee-tis-encounter
Title: "EE TIS Encounter"
Description: "A profile for basic encounter. (ee TERVISHOIUKONTAKT)"
* meta.versionId 0..1
* meta.versionId ^short = "(ee Versiooni number. Tekib TIS-is automaatselt iga muudatusega)"
* extension contains
    ExtensionEETISSummary named summary 0..1 and
    ExtensionEETISChange named change 1..1
* extension[summary] ^short = "(ee Vabatekstiline kokkuvõte ravist)"
* extension[change] ^short = "(ee Muudatuse tegija ja muutmise aeg)"
* identifier ^slicing.discriminator.type = #value
* identifier ^slicing.discriminator.path = "system"
* identifier ^slicing.rules = #open
* identifier ^slicing.description = "When there is a need for local identifier and across systems identifier, different systems must be used. (ee Nb! SYSTEM PUUDU veel!)"
* identifier ^slicing.ordered = false
* identifier ^short = "(ee Tervishoiukontakti identifikaatorid)"
* identifier contains
    ttoLocalIdentifier 1..1 and
    crossTtoIdentifier 0..1
* identifier[ttoLocalIdentifier] ^short = "(ee TTO infosüsteemi identifikaator)"
* identifier[crossTtoIdentifier] ^short = "(ee Keskne identifikaator, tekib TIS-is)"
* status ^short = "(ee Tervishoiukontakti elutsükli olek. Kasutusel planned, in-progress, completed, cancelled ja entered-in-error)"
* class 1..1
* class ^short = "(ee Tervishoiukontakti tüüp: ambulatoorne, statsionaarne, päevaravi, EMO, kiirabi. Siia vaja loendit!)"
* serviceType ^short = "(ee Osutatud tervishoiuteenus. Siia vaja loendit!)"
* subject 1..1
* subject only Reference($ee-mpi-patient)
* subject ^short = "(ee Patsient MPI-ist, ka tundmatu või anonüümne.)"
* subjectStatus 0..0
* episodeOfCare 1..1
* episodeOfCare only Reference(EETISEpisodeOfCare)
* episodeOfCare ^short = "(ee Juhtum, mille alla Tervishoiukontakt kuulub)"
* serviceProvider 1..1
* serviceProvider only Reference(EESPDOrganization)
* serviceProvider ^short = "(ee Haldav TTO. Peab olema sama mis Juhtumil managingOrganization)"
* participant ^short = "(ee Tervishoiukontaktis osalenud isikud. Nt tõlk.)"
* participant.type 0..1
* participant.type ^short = "(ee Osaleja roll. Tervishoiutöötajal kohustuslik. Siia vaja loendit!)"
* participant.period ^short = "(ee Osalemise periood)"
* participant.actor 1..1
* participant.actor only Reference(EESPDPractitioner or EESPDPractitionerRole or EEBaseRelatedPerson)
* participant.actor ^short = "(ee Viide osalejale)"
* actualPeriod ^short = "(ee Tegelik periood)"
* actualPeriod.start ^short = "(ee Tegelik algus. Kohustuslik, kui status=in-progress või completed)"
* actualPeriod.end ^short = "(ee Tegelik lõpp. Kohustuslik, kui status=completed)"
* reason ^short = "(ee Tervishoiukontakti põhjus)"
* reason.use ^short = "(ee Põhjuse kasutusotstarve)"
* reason.value ^short = "(ee RHK-10 kood, viide kliinilisele teabele või vabatekst. Siia vaja loendit!)"
* diagnosis ^short = "(ee Tervishoiukontaktiga seotud diagnoosid. NB! Eraldi teenus)"
* diagnosis.condition 1..1
* diagnosis.condition ^short = "(ee Viide diagnoosikande konkreetsele versioonile)"
* diagnosis.use 1..1
* diagnosis.use ^short = "(ee Diagnoosi roll, nt põhi või kaasuv. Siia vaja loendit!)"
* admission ^short = "(ee Vastuvõtu ja lahkumise andmed, ka ambulatoorsel visiidil)"
* admission.reAdmission ^short = "(ee Tervishoiukontakti liik: esmane või korduv visiit, statsionaaris korduv hospitaliseerimine. Siia vaja loendit!)"
* admission.dischargeDisposition ^short = "(ee Haiglaravi lõppemise tulemus: suunamise või suundumise tüüp, täpsustus vabatekstina text väljal. Siia vaja loendit!)"
* admission.destination ^short = "(ee TTO, kuhu patsient suunati)"
* location 0..1
* location ^short = "(ee Füüsiline toimumiskoht. Viide POLE SPD, sest nt kiirabil võib olla toimumiskohaks patsiendi kodu, mida pole SPD-s)"
* location.location only Reference(EEBaseLocation)
* location.location ^short = "(ee Viide toimumiskohale, aadress on Location ressursis)"
* account 0..0
* dietPreference 0..0
* specialArrangement 0..0
* specialCourtesy 0..0
* virtualService 0..0
* length 0..0
* careTeam ^short = "(ee Vaja Kiirabi profiilis, teistes mitte.)"
* careTeam 0..*

* obeys ee-tis-enc-1 and ee-tis-enc-2 and ee-tis-enc-3 and ee-tis-enc-4
