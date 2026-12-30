Profile: EETISProvenance
Parent: Provenance
Id: ee-tis-provenance
Title: "Provenance: EE TIS Muudatuse tegija"
Description: "Juhtumi või Tervishoiukontakti iga versiooni muudatuse tegija ja muutmise aeg."
* ^status = #draft

* . ^short = "(ee Muudatuse andmed)"

* target 1..1
* target only Reference(EETISEncounter or EETISEpisodeOfCare)
* target ^short = "(ee Muudetud Juhtumi või Tervishoiukontakti versioon)"

* recorded 1..1
* recorded ^short = "(ee Muutmise aeg. Ei asenda tegeliku perioodi aega)"

* agent 1..1
* agent ^short = "(ee Muudatuse tegija)"
* agent.who only Reference(Practitioner or PractitionerRole)
* agent.who ^short = "(ee Muudatuse teinud isik. Muuda viide SPD-le!)"
