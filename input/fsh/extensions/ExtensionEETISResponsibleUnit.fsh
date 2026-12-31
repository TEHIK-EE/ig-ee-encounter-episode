Extension: ExtensionEETISResponsibleUnit
Id: ee-tis-responsible-unit
Title: "Extension EE TIS Responsible Unit"
Description: "Unit that is responsible for the encounter. (ee TTO struktuuriüksus, mis vastutab Tervishoiukontakti eest.)"
Context: Encounter
* . ^short = "(ee Vastutav struktuuriüksus)"
* value[x] 1..1
* value[x] only Reference(EESPDOrganization)
* valueReference.identifier 1..1
* valueReference.identifier ^short = "(ee Struktuuriüksuse identifikaator TTO-s)"
* valueReference.display 1..1
* valueReference.display ^short = "(ee Struktuuriüksuse nimetus)"
