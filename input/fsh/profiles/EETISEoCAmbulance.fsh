Profile: EETISEpisodeOfCareAmbulance
Parent: EETISEpisodeOfCare
Id: ee-tis-episode-of-care-ambulance
Title: "EE TIS Episode of Care Ambulance"
Description: "A profile for ambulance Episode of Care. (ee Kiirabi JUHTUM)"

* extension contains
    ExtensionEETISEmergencyResponseCentreIncident named ercIncident 0..1
* extension[ercIncident] ^short = "(ee Viide Häirekeskuse juhtumile, kui Juhtum sai alguse Häirekeskuse väljakutsest)"
* status ^short = "(ee Juhtumi elutsükli olek. Kiirabil ainult active, finished ja entered-in-error)"
* type ^short = "(ee Juhtumi tüüp, alati kiirabi. Siia vaja loendit!)"
* period ^short = "(ee Juhtumi tegelik periood. Planeeritud perioodi kiirabil ei ole)"

* obeys ee-tis-eoc-amb-1