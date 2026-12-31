Extension: ExtensionEETISTreatmentCapability
Id: ee-tis-treatment-capability
Title: "Extension EE TIS Treatment Capability"
Description: "Capability of the place where patient was having care. (ee Ravikoha võimekus, millega patsienti Tervishoiukontakti ajal tegelikult raviti. (Endine VOODIPROFIIL))"
Context: Encounter
* . ^short = "(ee Ravivõimekuse kanne)"
* extension contains
    functionality 1..1 and
    specialty 1..1 and
    intensity 1..1 and
    specialCapability 0..* and
    period 1..1
* extension[functionality] ^short = "(ee Funktsionaalsus: ravikoha põhiline valdkond. Siia vaja loendit!)"
* extension[functionality].value[x] 1..1
* extension[functionality].value[x] only CodeableConcept
* extension[specialty] ^short = "(ee Eriala. Siia vaja loendit!)"
* extension[specialty].value[x] 1..1
* extension[specialty].value[x] only CodeableConcept
* extension[intensity] ^short = "(ee Ravi intensiivsus. Siia vaja loendit!)"
* extension[intensity].value[x] 1..1
* extension[intensity].value[x] only CodeableConcept
* extension[specialCapability] ^short = "(ee Erivõimekus, mida ravis tegelikult kasutati. Siia vaja loendit!)"
* extension[specialCapability].value[x] 1..1
* extension[specialCapability].value[x] only CodeableConcept
* extension[period] ^short = "(ee Kande kehtivuse periood)"
* extension[period].value[x] 1..1
* extension[period].value[x] only Period
* extension[period].valuePeriod.start 1..1
