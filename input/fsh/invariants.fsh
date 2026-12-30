
Invariant: ee-tis-eoc-stat-1
Description: "Lõpetatud statsionaarsel Juhtumil peab olema perioodi lõpp."
Severity: #error
Expression: "status = 'finished' implies period.end.exists()"

Invariant: ee-tis-eoc-stat-2
Description: "Lõpetatud statsionaarsel Juhtumil peab olema seisund haiglast väljakirjutamisel (ÄR-15)."
Severity: #error
Expression: "status = 'finished' implies extension.where(url = 'https://fhir.ee/encounter-episode/StructureDefinition/ee-tis-discharge-condition').exists()"

Invariant: ee-tis-eoc-stat-3
Description: "Lõpetatud statsionaarsel Juhtumil peab olema haiglaravi lõppemise tulemus."
Severity: #error
Expression: "status = 'finished' implies extension.where(url = 'https://fhir.ee/encounter-episode/StructureDefinition/ee-tis-discharge-outcome').exists()"

Invariant: ee-tis-eoc-amb-1
Description: "Kiirabi Juhtumi olek saab olla ainult aktiivne, lõpetatud või ekslikult sisestatud."
Severity: #error
Expression: "status = 'active' or status = 'finished' or status = 'entered-in-error'"
