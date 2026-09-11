# README.md + ROADMAP.md — vaste vorm voor het plandocument van een EA

Vaste opmaak voor de twee plandocumenten in `Main.RamonEA/<Naam>/`. De **`README.md`**
vertelt **wat** de EA is; de **`ROADMAP.md`** vertelt **hoe** hij wordt opgebouwd (welke
code-snippets en modules elke versie toevoegt). De README verwijst naar de ROADMAP; de
roadmap zelf staat **niet** in de README. Beide vormen staan hier — dit document is de
enige bron voor wat er in beide bestanden hoort.

De Status-sectie bovenin houdt twee dingen bij: de **plan-status** (is het plan af?) en
de **bouw-status per versie** (`gepland` -> `in bouw` -> `klaar`).

## De vaste vorm van README.md

````markdown
# <Naam>

**Status & voortgang:** zie `ROADMAP.md` → Status

<één alinea: wat de EA doet en hoe het plan eruitziet>

## Inputs

| Input | Default | Betekenis |
|---|---|---|
| `Inp...` | ... | ... |

> Het volledige opbouwplan (status, versies, logboek) staat in [ROADMAP.md](ROADMAP.md).
````

De README heeft **géén eigen status die meeschuift** — één bron: de Status-sectie van de
ROADMAP. Alleen als inputs of de uitleg veranderen, past de README mee.

## De vaste vorm van ROADMAP.md

````markdown
# <Naam> — Roadmap / opbouwplan

De README vertelt wat deze EA doet; dit document vertelt HOE hij wordt opgebouwd:
welke code-snippets en modules elke versie toevoegt.

## Status

Eén sectie bovenin, twee delen:

**Plan:** in opstelling    **Laatst bijgewerkt:** jjjj-mm-dd

<één zin: wat is al uitgewerkt, wat ontbreekt of wacht op bevestiging>

- Plan-waarden: `in opstelling` = het plan wordt nog geschreven (lege versie-secties,
  placeholders) of wacht nog op bevestiging door Ramon; `compleet` = alle
  versie-secties zijn volgens de template uitgewerkt én door Ramon bevestigd — de bouw
  (Fase 5) kan starten. Nieuwe versie-secties later toegevoegd (uitbreiding)? Zet de
  plan-status tijdelijk terug op `in opstelling` tot die secties bevestigd zijn, en
  werk de datum bij.
- Bestaande stap tussenvoegen (zoals een vervroegde tussenstap)? Voeg hem in als
  nieuwe versie en schuif de bestaande versienummers op (v0.1.0 wordt v0.2.0,
  enz.). Hergebruik géén nummer van een andere stap en verschuif versies met
  status `klaar` nooit. Het Logboek is chronologisch: bestaande regels blijven
  staan en krijgen één extra regel die de renummering vastlegt (wát verschoof
  en waarom). Kruisverwijzingen ("uitgebreid in v0.x.0", het Functie-overzicht,
  OnTick-referenties) worden in dezelfde sessie mee verplaatst — geen dubbele
  of zwevende versienummers achterlaten.

**Bouw per versie** (`gepland` -> `in bouw` -> `klaar`):

| Versie | Doel (één zin)           | Status  |
|--------|--------------------------|---------|
| v0.1.x | Doel van deze stap       | gepland |
| v0.2.x | Doel van de volgende stap| gepland |

## Zo werkt de EA (in woorden)

Vaste opzet langs de template-structuur (Template_Default): OnInit → OnDeinit → OnTick →
eigen functies. Vul per onderdeel in mensentaal in welke functies samen het resultaat
opleveren — de building blocks én de nieuwe functies, met dezelfde namen als in het
functie-overzicht:

- **OnInit** — welke inputs worden gevalideerd, welke indicatorhandles worden aangemaakt
  (indicator + parameters), magic number gezet.
- **OnDeinit** — wat wordt opgeruimd (handles, objecten, bestanden).
- **OnTick** — de vaste volgorde van de template, per stap de functie noemen:
  1. nieuwe-kaars gate — `IsNewBar()`: per bar i.p.v. per tick reageren;
  2. posities tellen — `CountOpenPositions()`: wat bepaalt de uitkomst (doorgaan,
     max posities, alleen buy/sell);
  3. voorwaarden — welke functie leest welke buffers, welke voorwaarden geven een
     koop-/verkoopsignaal;
  4. voorbereiden — prijs normaliseren (`NormalizePrice`) en lot bepalen (`CalcLot`);
  5. order + beheer — wat wordt geplaatst of gesloten, en welke beheer-logica
     (trailing, sluiten) is actief.
- **Eigen functies** — elke nieuwe functie in één zin: wat hij doet, wat hij leest en
  wat hij teruggeeft of bijwerkt.

Lukt het niet om een onderdeel concreet in te vullen, dan is het ontwerp daar nog niet
helder: markeer het als open vraag voor Ramon in plaats van het vaag te laten.

## Functie-overzicht

Alle functies van álle geplande versies bij elkaar, vóór er gebouwd wordt — zo zie je in
één oogopslag welke soort functies de EA krijgt:

| Functie             | Signatuur                        | Doel (één zin)                     | In versie | Bron             |
|---------------------|----------------------------------|------------------------------------|-----------|------------------|
| UpdateSwing         | `void UpdateSwing(bool, double)` | Houdt laatste/vorige swing bij     | v0.1.x    | nieuw            |
| IsNewBar            | `bool IsNewBar()`                | Reageren op nieuwe bar i.p.v. tick | —         | building block   |
| Ontester_SkipIfDone | —                                | Skip-header in OnInit              | v0.0.x    | ontester-include |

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

## Logboek

Chronologisch overzicht van wát er daadwerkelijk gebouwd en bevestigd is — één regel per
afgeronde bouwstap, onderaan aanvullen, bestaande regels nooit wijzigen.

| Datum | Versie | Wijziging (één zin) |
|---|---|---|
| jjjj-mm-dd | v0.1.x | <stap gebouwd + gecompileerd; door Ramon bevestigd> |
````

## Hoe bepaal je de stappen? (vóór versienummers)

De stapgrootte is de belangrijkste kwaliteit van een roadmap — niet de verdeling in
versienummers.

> **De stapgrootte-regel:** één versie = precies één van: één nieuwe functie, één
> inputs-groep, óf één wiring-wijziging in bestaande functies — nooit meerdere tegelijk.

Werk daarna in deze volgorde:

1. **Knip de strategie in bouwstenen** in mensentaal ("fractals lezen en loggen",
   "break detecteren en loggen", "entry plaatsen", "trailing stop"). Nog géén versienummers.
2. **Test elke bouwsteen op grootte** — de sizetest:
   - kan ik de bouwsteen in één zin uitleggen?
   - bevat hij exact **één** nieuw concept? (de stapgrootte-regel hierboven)
   - past de kern-snippet op één scherm?

   Zo nee -> splitsen. "Fractals lezen én swing-levels bijhouden én classificeren" is
   drie bouwstenen, niet één.
3. **Versienummers volgen pas ná de knip**: elke bouwsteen wordt 1–2 roadmap-versies;
   v0.0.0 is altijd het skeleton (includes, inputs, lees-/log-logica — **nooit**
   handelslogica).
4. **Trek de functielijst uit de bouwstenen**: elke bouwsteen impliceert 0–2 functies.
   Zet die als **Functie-overzicht** (tabel `Functie | Signatuur | Doel | In versie | Bron`)
   direct ná "Zo werkt de EA" — nieuwe functies én hergebruikte building blocks
   (`IsNewBar`, `CountOpenPositions`, `NormalizePrice`, `CalcLot`) en ontester-hooks met
   hun `Bron` (`nieuw` / `building block` / `ontester-include`). Zo weet Ramon vóóraf
   welke soort functies er komen en kan hij de indeling nog vóór de eerste regel code
   bijstellen.

**Goed vs. slecht** (zelfde strategie):

- ✅ v0.2.0 = alleen break-detectie + loggen
- ❌ v0.2.0 = break-detectie + entries + trailing stop (dat zijn drie bouwstenen ->
  drie versies; "het kan toch in één keer" is geen argument)
- ❌ filter (nieuws/magic) én handelslogica in één versie — dat zijn twee
  concepten; het filter wordt een eigen versie vóór de handelslogica

## Regels

- **Stapgrootte:** élke versie valt of staat met de **stapgrootte-regel** (bovenaan
  *Hoe bepaal je de stappen?*); toets elke nieuwe versie eraan vóór het bouwen.
- **Versienummers volgen de snippets** (CODEREGELS.md §1): een nieuw onderdeel/snippet =
  **MINOR**-bump (`v0.1.0` -> `v0.2.0`), een bugfix aan bestaande code = **PATCH**
  (`v0.2.0` -> `v0.2.1`), een fundamenteel andere strategie = **MAJOR** (aparte bucket: nieuw bestand met nieuw
  MAJOR-nummer in dezelfde EA-map, met een **eigen Status-sectie** en eigen versie-secties
  in deze ROADMAP; bestandsbeheer en done-registers per bucket: CODEREGELS.md §1 en
  de ontester-docs).
- **Status bijhouden (één plek):** alles staat in de `## Status`-sectie bovenin — de
  versie die gebouwd wordt -> `in bouw`, en pas `klaar` als de stap gecompileerd én door
  Ramon bevestigd is; de plan-status op `in opstelling` tijdens het schrijven en
  `compleet` zodra alle versie-secties uitgewerkt én bevestigd zijn (nieuwe secties
  zetten hem tijdelijk terug). Werk bij elke statuswijziging de datum bij.
- **Nieuwe sessie midden in de bouw:** staat een versie op `in bouw`, dan is dat de stap die
  als eerste wordt afgemaakt (compileren + checkpoint) vóórdat een nieuwe regel wordt
  opgepakt — `in bouw` betekent dat de vorige sessie ná het coderen is gestopt, vóór de
  bevestiging.
- **Nieuwe inzichten of wensen (van Ramon) = nieuwe versie-sectie** onderaan; bestaande
  secties niet stilletjes herschrijven (dan blijft de geschiedenis leesbaar). De roadmap
  volgt Ramon, niet andersom: hij bepaalt de bouwvolgorde en mag elk moment iets laten
  toevoegen; gebouwde secties blijven onaangetast.
- **Slotcheck vóór het bouwen:** loopt de bouw-tabel in de Status-sectie? Elke regel een doel van precies
  één zin; een regel die twee dingen beschrijft, wordt gesplitst.
- **Functie-overzicht bijhouden:** nieuwe functies komen als nieuwe rij onderaan;
  bestaande rijen niet stilletjes wijzigen (dan blijft de geschiedenis leesbaar).
- De kern-snippet is de **daadwerkelijke code** van die stap, zodat je zonder het `.mq5`
  te openen kunt zien wat er groeit.
- **Logboek bijwerken ná bevestiging:** elke door Ramon bevestigde bouwstap krijgt één
  regel (`Datum | Versie | Wijziging`) onderaan het logboek — niet tijdens het bouwen,
  niet vóór de bevestiging. Bestaande regels nooit wijzigen (het logboek is de vaste
  geschiedenis van wat er écht gebouwd is).
- **"Zo werkt de EA" mag mee-evolueren:** dit is de enige sectie die met het ontwerp mag
  veranderen (anders dan logboek en versie-secties, die append-only zijn); blijf
  synchroon met het functie-overzicht — verandert een functie, werk dan tekst én tabel
  samen bij.

## Voorbeeld — dezelfde koppen, ingevuld

Ingekort voorbeeld van de mini-strategie "swinglevels": de koppen zijn identiek aan de
vaste vorm hierboven (Status, Zo werkt de EA, versie-sectie, Logboek) — alleen de inhoud
verschilt. Koppen die hier ontbreken (zoals het Functie-overzicht) staan wel in de vaste
vorm en horen in een echte ROADMAP er gewoon bij.

````markdown
## Status

**Plan:** compleet    **Laatst bijgewerkt:** jjjj-mm-dd

Alle geplande versies zijn uitgewerkt en door Ramon bevestigd; v0.1.x is al gebouwd.

**Bouw per versie** (`gepland` -> `in bouw` -> `klaar`):

| Versie | Doel (één zin)          | Status |
|--------|--------------------------|--------|
| v0.1.x | Swinglevels bijhouden    | klaar  |
| v0.2.x | Structuur/trend bepalen  | gepland|

## Zo werkt de EA (in woorden)

- **OnInit** — inputvalidatie via `CheckInputs()`; de fractal-indicator-handle wordt
  aangemaakt en de magic number gezet.
- **OnDeinit** — de indicator-handle wordt vrijgegeven (IndicatorRelease).
- **OnTick** — de vaste volgorde:
  1. nieuwe-kaars gate — `IsNewBar()`: alleen per bar reageren;
  2. posities tellen — `CountOpenPositions()`: bij het maximaal aantal posities geen
     nieuwe entry;
  3. voorwaarden — `UpdateFractals()` leest per nieuwe bar de fractal-buffers en roept
     `UpdateSwing()` aan; `LogSwing()` schrijft elke swinglevel-wijziging weg;
  4. voorbereiden — nog niet in deze versies;
  5. order + beheer — nog niet in deze versies (de structuur die hieruit volgt, wordt
     in v0.2.x gebruikt).
- **Eigen functies** — `UpdateFractals()` (leest buffers, werkt swinglevels bij),
  `UpdateSwing(bool, double)` (houdt laatste/vorige high en low bij), `LogSwing(...)`
  (logt elke wijziging).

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

## Logboek

| Datum | Versie | Wijziging (één zin) |
|---|---|---|
| jjjj-mm-dd | v0.1.x | Swinglevels bijhouden gebouwd + gecompileerd; door Ramon bevestigd |
````
