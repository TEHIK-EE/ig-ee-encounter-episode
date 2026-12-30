Extension: ExtensionEETISChanger
Id: ee-tis-changer
Title: "Changer of Encounter or EoC"
Description: "Extension for the need of changing anything in Encounter or EoC"
* ^version = "1.0.0"
* ^status = #draft
* ^context[0].type = #element
* ^context[=].expression = "EpisodeOfCare"
* ^context[+].type = #element
* ^context[=].expression = "Encounter"
* . ^short = "Used when there is a need to change something."
* value[x] only Reference(Practitioner or PractitionerRole)