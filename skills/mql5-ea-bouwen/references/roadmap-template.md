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

## Functie-overzicht

Alle functies van álle geplande versies bij elkaar, vóór er gebouwd wordt — zo zie je in
één oogopslag welke soort functies de EA krijgt:

| Functie              | Signatuur                              | Doel (één zin)                  | In versie | Bron             |
|----------------------|----------------------------------------|---------------------------------|-----------|------------------|
| UpdateSwing          | `void UpdateSwing(bool, double)`       | Houdt laatste/vorige swing bij  | v0.1.x    | nieuw            |
| IsNewBar             | `bool IsNewBar()`                      | Reageren op nieuwe bar i.p.v. tick | —      | building block   |
| Ontester_SkipIfDone  | —                                      | Skip-header in OnInit           | v0.0.x    | ontester-include |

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

## Hoe bepaal je de stappen? (vóór versienummers)

De stapgrootte is de belangrijkste kwaliteit van een roadmap — niet de verdeling in
versienummers. Werk daarom in deze volgorde:

1. **Knip de strategie in bouwstenen** in mensentaal ("fractals lezen en loggen",
   "break detecteren en loggen", "entry plaatsen", "trailing stop"). Nog géén versienummers.
2. **Test elke bouwsteen op grootte** — de sizetest:
   - kan ik de bouwsteen in één zin uitleggen?
   - bevat hij exact **één** nieuw concept? (max één van: één nieuwe functie, één
     inputs-groep, óf één wiring-wijziging)
   - past de kern-snippet op één scherm?

   Zo nee -> splitsen. "Fractals lezen én swing-levels bijhouden én classificeren" is
   drie bouwstenen, niet één.
3. **Versienummers volgen pas ná de knip**: elke bouwsteen wordt 1–2 roadmap-versies;
   v0.0.0 is altijd het skeleton (includes, inputs, lees-/log-logica — **nooit**
   handelslogica).
4. **Trek de functielijst uit de bouwstenen**: elke bouwsteen impliceert 0–2 functies.
   Zet die als **Functie-overzicht** (tabel `Functie | Signatuur | Doel | In versie | Bron`)
   direct ná het status-overzicht — nieuwe functies én hergebruikte building blocks
   (`IsNewBar`, `CountOpenPositions`, `NormalizePrice`, `CalcLot`) en ontester-hooks met
   hun `Bron` (`nieuw` / `building block` / `ontester-include`). Zo weet Ramon vóóraf
   welke soort functies er komen en kan hij de indeling nog vóór de eerste regel code
   bijstellen.

**Goed vs. slecht** (zelfde strategie):

- ✅ v0.2.0 = alleen break-detectie + loggen
- ❌ v0.2.0 = break-detectie + entries + trailing stop (dat zijn drie bouwstenen ->
  drie versies; "het kan toch in één keer" is geen argument)

## Regels

- **Eén versie = precies één van: één nieuwe functie, één inputs-groep, óf één
  wiring-wijziging in bestaande functies** — nooit meerdere tegelijk, even groot als één
  Fase-4-stap (bv. "swing-levels bijhouden en loggen" — niet "break-detectie + entries +
  exits" in één versie).
- **Versienummers volgen de snippets** (CONTEXT.md §3): een nieuw onderdeel/snippet =
  **MINOR**-bump (`v0.1.0` -> `v0.2.0`), een bugfix aan bestaande code = **PATCH**
  (`v0.2.0` -> `v0.2.1`), een fundamenteel andere strategie = **MAJOR** (aparte bucket).
- **Status bijwerken bij elke bouwstap**: de versie die gebouwd wordt -> `in bouw`, en pas
  `klaar` als de stap gecompileerd én door Ramon bevestigd is (update daarnaast de
  `Status:`-regel bovenin de README).
- **Nieuwe inzichten = nieuwe versie-sectie** onderaan; bestaande secties niet stilletjes
  herschrijven (dan blijft de geschiedenis leesbaar).
- **Slotcheck vóór het bouwen:** loopt de status-tabel? Elke regel een doel van precies
  één zin; een regel die twee dingen beschrijft, wordt gesplitst.
- **Functie-overzicht bijhouden:** nieuwe functies komen als nieuwe rij onderaan;
  bestaande rijen niet stilletjes wijzigen (dan blijft de geschiedenis leesbaar).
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
