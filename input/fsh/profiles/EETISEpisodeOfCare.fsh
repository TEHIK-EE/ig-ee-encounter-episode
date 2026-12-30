Profile: EETISEpisodeOfCare
Parent: EEBaseEpisodeOfCare
Id: ee-tis-episode-of-care
Title: "EE TIS Episode of Care"
Description: "A profile for universal Episode of Care.(ee JUHTUM ehk raviepisood)"
* meta.versionId ^short = "versiooni identifikaator. Automaatne versiooninumber, mis muutub iga andmekirje muudatusega (nt staatus, kuupäev, jne). "
* meta.versionId 0..1
* meta.security ^short = "Konfidentsiaalsus slice? patsiendile/arstile/eestkostjale"
//* text ^short = "Episoodi vabatekstiline nimetus arsti poolt.TTO poolt pandud vabatekstiline nimetus. Väljakuvamise vaatest patsiendile - kui see on olemas, siis kuvada seda (on inimkeelsem patsiendile)."
* extension contains
    ExtensionEETISEoCorEncounterReference named relations 0..* and
    ExtensionEETISSummary named eocName 0..1 and
    ExtensionEETISChanger named changer 0..1
* identifier ^short = "Kas see oleks vaja sliceda?"
* identifier ^slicing.discriminator.type = #value
* identifier ^slicing.discriminator.path = "system"
* identifier ^slicing.rules = #open
* identifier ^slicing.description = "When there is a need for local identifier and overall identifier, different systems must be used. (ee Unikaalne identifikaator TIS-is. Luuakse automaatselt ja jääb püsima kogu elutsükli jooksul. Nb! SYSTEM PUUDU veel!)"
* identifier ^slicing.ordered = false
* identifier contains
    ttoLocalIdentifier 1..1 and
    crossTtoIdentifier 0..1
* identifier ^short = "Identifier. (ee Unikaalne identifikaator, mis määratleb konkreetse raviepisoodi. Luuakse automaatselt ja jääb püsima kogu elutsükli jooksul.)"
* status ^short = "(ee Juhtumi elutsükli olek. Näitab episoodi hetkeolekut ehk millises olekutsüklis see parajasti on. Kohustuslik väli.HL7 LOENDi tõlge?)"
* statusHistory ^short = "(ee Loetleb varasemad olekud koos ajavahemikega, mil need kehtisid. Tekib süsteemis automaatselt muudatuste põhjal.)"
* statusHistory.status ^short = "Varasem Episoodi olek.Sama loend nagu episoodi staatusel"
* statusHistory.status 1..1
* statusHistory.period 1..1
* statusHistory.period ^short = "Varasema Episoodi oleku periood (alguse ja lõpu kuupäev ning kellaajad.)"
* type ^short = "(ee Juhtumi tüüp. ambulatoorne, statsionaarne, päevaravi, kiirabi. NB! LOEND ja fix väärtus per profiil?)"
* type 1..1
* period ^short = "(ee Määratleb episoodi alguse ja lõpu kuupäeva ning kellaaja. Vajalik kestvuse ja aruandluse jaoks. PLANEERITUD periood - kas võiks kombineerida status:planned+period? Kas neid on vaja samaaegselt näha? )"
* period.start 1..1
* period.end 0..1
* period.end ^short = "(ee Kohustuslik, kui status=finished, vaja invarianti?)"
* reason ^short = "(ee Põhjuseks võib olla näiteks sümptom, diagnoositud või kahtlustatav terviseseisund, kliiniline leid, kavandatud tervishoiuprotseduur või muu asjaolu, näiteks liiklusõnnetus või juhiloa saamiseks tehtav tervisekontroll.)"
* reason.use ^short = "Määratleb põhjuse kasutusotstarbe, st millist rolli konkreetne põhjus episoodis täidab."
* reason.value ^short = "(ee RHK-10 kood asjaolu kohta, mis ei eelda eraldi diagnoosikannet. VÕI Viide muule asjakohasele kliinilisele teabele (nt kliiniline leid, kavandatud protseduur). Binding vaja teha!)"
* reason.value.reference ^short = "(ee Viide diagnoosiregistri asjakohase diagnoosikande konkreetsele versioonile.)"
* reason.value.concept.text ^short = "(ee Juhtumi põhjus vabatekstina, kui muu esitusviis ei sobi.)"
* diagnosis 0..*
* diagnosis ^short = "(ee Loetleb diagnoosid või seisundid, mis on episoodiga seotud.)"
* diagnosis.use ^short = "(ee Viidatud diagnoosi roll Juhtumi kontekstis (nt põhi või kaasuv diagnoos). LOEND!)"
* diagnosis.use 1..1
* diagnosis.condition ^short = "(Viited diagnoosiregistri diagnoosikannete konkreetsetele versioonidele koos diagnoosirollidega.)"
* diagnosis.condition 1..1
* patient only Reference(EEBasePatient)
* patient ^short = "(ee Nb! Siia vist ei saa panna MPI patient verified, juhul kui on ka muid patient viiteid vaja kasutada?)"
* managingOrganization only Reference(EESPDOrganization)
* managingOrganization 1..1
* careManager only Reference(EESPDPractitioner or EESPDPractitionerRole)
* careManager ^short = "TTO (nt arst), kes vastutab patsiendi ravi koordineerimise eest episoodi vältel. TTO IS-i ja TTO sisese tööprotsessi kokkuleppe küsimus. Viide TTO-le vastavalt SPD andmestikule. Ei ole manuaalselt täidetav vaid TTO IS-is poolt automaatselt defineeritav ja määratav."
* careTeam ^short = "(ee Episoodiga seotud tervishoiutöötajad või meeskonnad.)"
//* referralRequest ^short = " (ee Viide saatekirjale või suunamisele, mille alusel episood algatati.)"
* account 0..0 //^short = "(ee Episoodiga seotud arveldus- või finantskonto.)"
* referralRequest 0..0