# ROADMAP.md — opbouwplan voor een EA

Vaste opmaak voor `Main.RamonEA/<Naam>/ROADMAP.md` — het **aparte** document dat beschrijft
**hoe** de EA wordt opgebouwd: welke code-snippets en modules elke versie toevoegt. De
`README.md` in dezelfde map vertelt **wat** de EA is en verwijst naar dit document; de
roadmap staat dus **niet** in de README.

De status-kolom loopt mee tijdens het bouwen: `gepland` -> `in bouw` -> `klaar`.

## Template

````markdown
# <Naam> — Roadmap / opbouwplan

De README vertelt wat deze EA doet; dit document vertelt HOE hij wordt opgebouwd:
welke code-snippets en modules elke versie toevoegt.

## Status-overzicht

| Versie | Doel (één zin)          | Status  |
|--------|--------------------------|---------|
| v0.1.x | Doel van deze stap       | gepland |
| v0.2.x | Doel van de volgende stap| gepland |

## v0.1.x — <doel>

**Code die deze versie toevoegt:**
- globale variabelen: `...`
- functies: `...()` (met signatuur)
- inputs: `Inp...`
- gewijzigde bestaande functies: `...()` roept nu ook `...()` aan

**Kern-snippet (de daadwerkelijke code van deze stap):**
```mql5
<code van deze stap>
```

## v0.2.x — <doel>
...
````

## Regels

- **Eén versie = één bouwbaar onderdeel / één code-snippet**, even groot als één
  Fase-4-stap (bv. "swing-levels bijhouden en loggen" — niet "break-detectie + entries +
  exits" in één versie).
- **Versienummers volgen de snippets** (CONTEXT.md §3): een nieuw onderdeel/snippet =
  **MINOR**-bump (`v0.1.0` -> `v0.2.0`), een bugfix aan bestaande code = **PATCH**
  (`v0.2.0` -> `v0.2.1`), een fundamenteel andere strategie = **MAJOR** (aparte bucket).
- **Status bijwerken bij elke bouwstap**: de versie die gebouwd wordt -> `in bouw`, en pas
  `klaar` als de stap gecompileerd én door Ramon bevestigd is.
- **Nieuwe inzichten = nieuwe versie-sectie** onderaan; bestaande secties niet stilletjes
  herschrijven (dan blijft de geschiedenis leesbaar).
- De kern-snippet is de **daadwerkelijke code** van die stap, zodat je zonder het `.mq5`
  te openen kunt zien wat er groeit.

## Voorbeeld

````markdown
## Status-overzicht

| Versie | Doel (één zin)          | Status |
|--------|--------------------------|--------|
| v0.1.x | Swinglevels bijhouden    | klaar  |
| v0.2.x | Structuur/trend bepalen  | gepland|

## v0.1.x — Swinglevels bijhouden

**Code die deze versie toevoegt:**
- globale variabelen: `gSwingHigh`, `gSwingLow`, `gPrevHigh`, `gPrevLow`
- functies: `UpdateSwing(bool isHigh, double prijs)`, `LogSwing(...)`
- gewijzigde bestaande functies: `UpdateFractals()` roept na elke nieuwe fractal
  `UpdateSwing()` aan

**Kern-snippet:**
```mql5
void UpdateSwing(const bool isHigh, const double prijs)
{
   if(isHigh) { gPrevHigh = gSwingHigh; gSwingHigh = prijs; }
   else       { gPrevLow  = gSwingLow;  gSwingLow  = prijs; }
}
```
````
