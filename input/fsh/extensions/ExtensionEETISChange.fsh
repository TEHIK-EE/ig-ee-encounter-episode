Extension: ExtensionEETISChange
Id: ee-tis-change
Title: "Extension EE TIS Change"
Description: "Time and changer of latest modification of encounter/episode. (ee Juhtumi või Tervishoiukontakti viimase muudatuse tegija ja aeg.)"
Context: EpisodeOfCare, Encounter
* ^status = #draft
* . ^short = "(ee Muudatuse andmed)"
* extension contains
    changedBy 1..1 and
    changedAt 1..1
* extension[changedBy] ^short = "(ee Muudatuse tegija)"
* extension[changedBy].value[x] only Reference(EESPDPractitioner or EESPDPractitionerRole)
* extension[changedBy].value[x] 1..1
* extension[changedAt] ^short = "(ee Muutmise aeg)"
* extension[changedAt].value[x] only dateTime
* extension[changedAt].value[x] 1..1