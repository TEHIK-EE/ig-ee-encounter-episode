window.artifactsTableData = {
  "en": {
    "labels": {
      "type":        "Type",
      "category":    "Category",
      "useGrouping": "Use grouping",
      "clearAll":      "Clear all",
      "linkToSection": "Link to this section",
      "headings":      "Headings",
      "headingsFull":  "Full",
      "headingsTitle": "Title",
      "headingsNone":  "None"
    },
    "groupDescriptions": {
      "-str-logicalmodel": "These define data models that represent the domain covered by this implementation guide in more business-friendly terms than the underlying FHIR resources."
      ,"-str-profile": "These define constraints on FHIR resources for systems conforming to this implementation guide."
      ,"-str-extension": "These define constraints on FHIR data types for systems conforming to this implementation guide."
      ,"-ex-example": "These are example instances that show what data produced and consumed by systems conforming with this implementation guide might look like."
    },
    "rows": [
      { "p":1, "gid":"-str-logicalmodel", "g":"Structures: Logical Models", "n":"Tervishoiukontakt. TEST", "i":"EETISEncounterLM", "t":"StructureDefinition", "u":"StructureDefinition-EETISEncounterLM.html", "r":"StructureDefinition/EETISEncounterLM", "d":"<p>TEST model for Encounter</p>" },
      { "p":2, "gid":"-str-profile", "g":"Structures: Resource Profiles", "n":"EE TIS Encounter", "i":"ee-tis-encounter", "t":"StructureDefinition", "u":"StructureDefinition-ee-tis-encounter.html", "r":"StructureDefinition/ee-tis-encounter", "d":"<p>A profile for basic encounter. (ee TERVISHOIUKONTAKT v KONTAKT)</p>" },
      { "p":2, "gid":"-str-profile", "g":"Structures: Resource Profiles", "n":"EE TIS Episode of Care", "i":"ee-tis-episode-of-care", "t":"StructureDefinition", "u":"StructureDefinition-ee-tis-episode-of-care.html", "r":"StructureDefinition/ee-tis-episode-of-care", "d":"<p>A profile for basic Episode of Care.(ee RAVIEPISOOD)</p>" },
      { "p":2, "gid":"-str-profile", "g":"Structures: Resource Profiles", "n":"EE TIS Stationary Encounter", "i":"ee-tis-encounter-stationary", "t":"StructureDefinition", "u":"StructureDefinition-ee-tis-encounter-stationary.html", "r":"StructureDefinition/ee-tis-encounter-stationary", "d":"<p>A profile for stationary encounter. (ee Statsionaarne TERVISHOIUKONTAKT)</p>" },
      { "p":3, "gid":"-str-extension", "g":"Structures: Extension Definitions", "n":"Any free form text needed", "i":"ee-tis-summary", "t":"StructureDefinition", "u":"StructureDefinition-ee-tis-summary.html", "r":"StructureDefinition/ee-tis-summary", "d":"<p>Extension for the need of adding textual summary or any other free form text to resource</p>" },
      { "p":3, "gid":"-str-extension", "g":"Structures: Extension Definitions", "n":"Communication (ee SUHTLUSVIIS)", "i":"ee-tis-communication-type", "t":"StructureDefinition", "u":"StructureDefinition-ee-tis-communication-type.html", "r":"StructureDefinition/ee-tis-communication-type", "d":"<p>Extension for the need of adding type of communication. (ee Suhtlusviis kaug/ video/telefon)</p>" },
      { "p":3, "gid":"-str-extension", "g":"Structures: Extension Definitions", "n":"EoC or Encounter reference", "i":"ee-tis-eoc-or-encounter-reference", "t":"StructureDefinition", "u":"StructureDefinition-ee-tis-eoc-or-encounter-reference.html", "r":"StructureDefinition/ee-tis-eoc-or-encounter-reference", "d":"<p>Extension for the need of referencing episode of care or encounter</p>" },
      { "p":4, "gid":"-ex-example", "g":"Example: Example Instances", "n":"Example of ambulatory encounter", "i":"encounter1", "t":"Encounter", "u":"Encounter-encounter1.html", "r":"Encounter/encounter1", "d":"<p>Näidis ambulatoorsest tervishoiukontaktist: rutiinne esmane visiit kahe osalejaga.</p>" },
      { "p":4, "gid":"-ex-example", "g":"Example: Example Instances", "n":"Example of episode of care", "i":"episodeofcare1", "t":"EpisodeOfCare", "u":"EpisodeOfCare-episodeofcare1.html", "r":"EpisodeOfCare/episodeofcare1", "d":"<p>Näidis raviepisoodist: ambulatoorne uroloogia raviepisood, mis on seotud ühe tervishoiukontaktiga.</p>" }
    ]
  }
};
