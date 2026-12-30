Extension: ExtensionEETISEmergencyResponseCentreIncident
Id: ee-tis-emergency-response-centre-incident
Title: "EE TIS Emergency Response Centre Incident"
Description: "Häirekeskuse juhtumi tunnus, kui kiirabi Juhtum sai alguse Häirekeskuse väljakutsest."
Context: EpisodeOfCare
* . ^short = "(ee Häirekeskuse juhtumi tunnus. Mitme patsiendiga õnnetusel viitavad kõik Juhtumid samale tunnusele)"
* value[x] 1..1
* value[x] only Identifier
