Extension: ExtensionEETISDischargeOutcome
Id: ee-tis-discharge-outcome
Title: "Extension EE TIS Discharge Outcome"
Description: "Discharge outcome. (ee Kuhu patsient haiglast väljakirjutamisel suunati või suundus.)"
Context: EpisodeOfCare
* ^status = #draft
* . ^short = "(ee Haiglaravi lõppemise tulemus)"
* extension contains
    disposition 0..1 and
    destination 0..1 and
    note 0..1
* extension[disposition] ^short = "(ee Patsiendi suunamise või suundumise tüüp. BB! Vaja loendit!)"
* extension[disposition].value[x] 1..1
* extension[disposition].value[x] only CodeableConcept
//* extension[disposition].valueCodeableConcept from EETISDischargeDispositionVS (required)
* extension[destination] ^short = "(ee TTO, kuhu patsient suunati)"
* extension[destination].value[x] 1..1
* extension[destination].value[x] only Reference(EEBaseOrganization)
* extension[note] ^short = "(ee Suundumise vabatekstiline täpsustus)"
* extension[note].value[x] 1..1
* extension[note].value[x] only string
