Profile: EETISEpisodeOfCareInpatient
Parent: EETISEpisodeOfCare
Id: ee-tis-episode-of-care-inpatient
Title: "EE TIS Episode of Care Inpatient"
Description: "A profile for inpatient/stationary Episode of Care. (ee Statsionaarne JUHTUM)"
//* ^status = #draft* 
* extension contains
    ExtensionEETISDischargeCondition named dischargeCondition 0..1 and
    ExtensionEETISDischargeOutcome named dischargeOutcome 0..1
* extension[dischargeCondition] ^short = "(ee Seisund haiglast väljakirjutamisel. Kohustuslik, kui status=finished)"
* extension[dischargeOutcome] ^short = "(ee Haiglaravi lõppemise tulemus. Kohustuslik, kui status=finished)"
* type ^short = "(ee Juhtumi tüüp, alati statsionaarne. Vaja loendit!)"
* period.end ^short = "(ee Juhtumi lõpp. Kohustuslik, kui status=finished)"


* obeys ee-tis-eoc-stat-1 and ee-tis-eoc-stat-2 and ee-tis-eoc-stat-3
