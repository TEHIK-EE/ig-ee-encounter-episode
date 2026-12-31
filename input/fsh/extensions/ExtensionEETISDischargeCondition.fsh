Extension: ExtensionEETISDischargeCondition
Id: ee-tis-discharge-condition
Title: "Extension EE TIS Discharge Condition"
Description: "Condition of patient when discharged. (ee Patsiendi seisund haiglast väljakirjutamisel.)"
Context: EpisodeOfCare
* ^status = #draft
* . ^short = "(ee Patsiendi seisund haiglast väljakirjutamisel, nt paranenud, surnud, muutuseta, halvenenud. Loend sidumata)"
* value[x] 1..1
* value[x] only CodeableConcept