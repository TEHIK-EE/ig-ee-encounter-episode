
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

Invariant: ee-tis-enc-1
Description: "Aktiivsel ja lõpetatud Tervishoiukontaktil peab olema tegeliku perioodi algus."
Severity: #error
Expression: "(status = 'in-progress' or status = 'completed') implies actualPeriod.start.exists()"

Invariant: ee-tis-enc-2
Description: "Lõpetatud Tervishoiukontaktil peab olema tegeliku perioodi lõpp."
Severity: #error
Expression: "status = 'completed' implies actualPeriod.end.exists()"

Invariant: ee-tis-enc-3
Description: "Tervishoiutöötajast osalejal peab olema roll."
Severity: #error
Expression: "type.exists() or actor.reference.contains('RelatedPerson/')"

Invariant: ee-tis-enc-4
Description: "Osaleja periood peab jääma Tervishoiukontakti tegeliku perioodi sisse."
Severity: #error
Expression: "participant.where(period.start < %resource.actualPeriod.start or period.end > %resource.actualPeriod.end).empty()"

Invariant: ee-tis-enc-5
Description: "Ravivõimekuse periood peab jääma Tervishoiukontakti tegeliku perioodi sisse."
Severity: #error
Expression: "extension.where(url = 'https://fhir.ee/encounter-episode/StructureDefinition/ee-tis-treatment-capability').extension.where(url = 'period').value.ofType(Period).where(start < %resource.actualPeriod.start or end > %resource.actualPeriod.end).empty()"

Invariant: ee-tis-enc-6
Description: "Kiirabi Tervishoiukontakti olek saab olla ainult aktiivne, lõpetatud või ekslikult sisestatud."
Severity: #error
Expression: "status = 'in-progress' or status = 'completed' or status = 'entered-in-error'"

Invariant: ee-tis-enc-7
Description: "Lõpetatud kiirabi Tervishoiukontaktil peab olema tulemus."
Severity: #error
Expression: "status = 'completed' implies admission.dischargeDisposition.exists()"
