Extension: ExtensionEETISChange
Id: ee-tis-change
Title: "EE TIS Change"
Description: "Juhtumi või Tervishoiukontakti viimase muudatuse tegija ja aeg."
Context: EpisodeOfCare, Encounter
* ^status = #draft
* . ^short = "(ee Muudatuse andmed)"
* extension contains
    changedBy 1..1 and
    changedAt 1..1
* extension[changedBy] ^short = "(ee Muudatuse tegija)"
* extension[changedBy].value[x] only Reference(EEBasePractitioner or EEBasePractitionerRole)
* extension[changedBy].value[x] 1..1
* extension[changedAt] ^short = "(ee Muutmise aeg)"
* extension[changedAt].value[x] only instant
* extension[changedAt].value[x] 1..1