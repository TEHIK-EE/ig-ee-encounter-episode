Profile: EETISEpisodeOfCareDayTreatment
Parent: EETISEpisodeOfCare
Id: ee-tis-episode-of-care-day-treatment
Title: "EE TIS Episode of Care Day Treatment"
Description: "A profile for day treatment Episode of Care. (ee Päevaravi JUHTUM)"
* extension contains
    ExtensionEETISDischargeCondition named dischargeCondition 0..1 and
    ExtensionEETISDischargeOutcome named dischargeOutcome 0..1
* extension[dischargeCondition] ^short = "(ee Seisund haiglast väljakirjutamisel. Kohustuslik, kui status=finished)"
* extension[dischargeOutcome] ^short = "(ee Haiglaravi lõppemise tulemus. Kohustuslik, kui status=finished)"
* type ^short = "(ee Juhtumi tüüp, alati statsionaarne. LOEND!)"
* period.end ^short = "(ee Juhtumi lõpp. Kohustuslik, kui status=finished)"

* obeys ee-tis-eoc-stat-1 and ee-tis-eoc-stat-2 and ee-tis-eoc-stat-3