Extension: ExtensionEETISResponsibleUnit
Id: ee-tis-responsible-unit
Title: "EE TIS Responsible Unit"
Description: "TTO struktuuriüksus, mis vastutab Tervishoiukontakti eest."
Context: Encounter
* . ^short = "(ee Vastutav struktuuriüksus)"
* value[x] 1..1
* value[x] only Reference(EEBaseOrganization)
* valueReference.identifier 1..1
* valueReference.identifier ^short = "(ee Struktuuriüksuse identifikaator TTO-s)"
* valueReference.display 1..1
* valueReference.display ^short = "(ee Struktuuriüksuse nimetus)"
