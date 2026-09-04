---
name: mql5-ea-bouwen
description: "Bouwt een MQL5 Expert Advisor (EA) in Ramon's repo op de vaste 'plan eerst, bouw daarna in kleine stappen'-manier: eerst de code-algemeen schetsen (modules, dataflow, inputs), dat plan als README.md + ROADMAP.md in de EA-map vastleggen, en de EA dan INTERACTIEF versie voor versie opbouwen via kleine code-snippets (per stap een nieuw _V.x.y.z-bestand + checkpoint). Gebruik dit skill wanneer Ramon een nieuwe strategie 'in code wil zetten', een EA wil bouwen of opzetten, of een bestaande EA stap voor stap wil uitbreiden (trailing stop, nieuwsfilter, entry-logica, enz.) — ook als hij alleen maar een handelsidee beschrijft en niet letterlijk om een plan of een build vraagt. Werkt samen met mql5-onboarding (laadt de huisregels); dit skill levert de plan+build-workflow erbovenop."
---

# MQL5 EA-bouwen — plan eerst, bouw in kleine stappen

Dit skill begeleidt de vaste "Ramon-werkwijze" voor het klaarmaken van een EA.
De kern: **eerst het algemeen plaatje en het plan in `README.md` + `ROADMAP.md`, dán de
code — en die code groeit één overzichtelijk onderdeel per stap**, versie voor versie. Dit is bewust
anders dan alles in één berg kloppen: een EA is makkelijk verkeerd te bouwen, en kleine,
begrepen stappen zijn controleerbaar en corrigeerbaar. README.md + ROADMAP.md samen zijn de
gedeelde waarheid waar jij en de AI steeds naar terugverwijzen.

## Complementair aan de andere skills

- **`mql5-onboarding`** laadt de kern-context en de huisregels. Maak daar gebruik van als
  Fase 0: volg diens laadstap en lees `_docs/CONTEXT.md` en `_docs/CODEREGELS.md` live
  (ze kunnen gewijzigd zijn, dus niet uit het geheugen).
- **`mql5-coderegels`** houdt `CODEREGELS.md` actueel — dat doe je ná het bouwen, niet tijdens.
- Dit skill levert de **plan+build-workflow** zelf: intentie, architectuur-schets, README-plan
  en de incrementele opbouw.

## Fase 0 — Regels laden (altijd eerst)

Volg de laadstap van `mql5-onboarding`: lees CONTEXT.md en CODEREGELS.md; bij een **nieuwe**
EA start je vanuit `Main.RamonEA/OntesterTemplate/` en lees je
`OntesterTemplate/README_ontester_template.md`. De werkwijze "groeien per versie" werkt als
in Fase 2-4 van dit skill; de vaste vorm staat in het generieke opbouwplan
`references/roadmap-template.md`: één doel per versienummer — en dat plan komt in een
**apart `ROADMAP.md`** in de EA-map, **niet** in de README (zie Fase 3).

## Fase 1 — Intentie vastleggen

Stel kort vast, als het niet al in de vraag zit:

- **Strategienaam** (+ gewenste mapnaam)
- **Tijdframe(s)**
- **Handelsplan** — elke stap in mensentaal: signaal, entry, stop, take-profit, money-management
- **Extra eisen** — nieuwsfilter, trailing stop, OnTester voor Darwinex, enz.

Onklaarheid: vraag door. Een aanname voorstellen mag alléén als Ramon die richting zelf
heeft geopperd of bevestigd ("bedoel je X, zoals je net zei?") — maak het hem zo makkelijk
mogelijk om "ja" te zeggen. Verzin nooit zelf een strategie: verwijzingen in de docs,
recent gewijzigde bestanden (bv. een nieuwe indicator) en voorbeeld-mappen zijn context,
geen opdracht.

## Fase 2 — Architectuur schetsen (algemeen plaatje, vóór code)

Beschrijf beknopt in het Nederlands hoe de code eruit zal zien, vóór je iets schrijft:

- **Modules/functies** — de **volledige functielijst**: voor elke functie naam + signatuur
  + doel in één zin — de nieuwe functies én de hergebruikte bouwstenen
  (`IsNewBar`, `CountOpenPositions`, `NormalizePrice`, `CalcLot`) met waar ze dienen.
  Zo weet Ramon vóóraf welke soort functies er komen en kan hij ze nog vóór de eerste
  regel code bijstellen.
- **Dataflow** — welke informatie (indicator, al-gesloten bar) de logica voedt; reageren op
  elke tick of op een nieuwe bar.
- **Inputs** — de voorziene input-groepen, met `Inp`-prefix.
- **Ontester** — wordt dit een backtest-EA (ontester-hooks meenemen) of een losse EA?

Doel: Ramon herkent zijn strategie erin en kan fouten vóóraf herstellen. Geen essays — een
kort, scherp overzicht.

Sluit Fase 2 af met de **bouwstenen-knip**: verdeel de strategie in een genummerde lijst van
bouwstenen in mensentaal ("fractals lezen en loggen", "break detecteren en loggen", "entry
plaatsen", "trailing stop"). Dit is de concept-indeling waar de roadmap-versies in Fase 3 uit
volgen — nog zonder versienummers. Vuistregel: een bouwsteen die je niet in één zin kunt
uitleggen, is er eigenlijk twee.

## Fase 3 — Plan naar README + apart ROADMAP-document

Schrijf in `Main.RamonEA/<Naam>/` **twee** documenten:

**`README.md`** — wát de EA is (vaste vorm, zie `references/roadmap-template.md`):
- **Status** bovenaan — welke versie staat klaar, wat zit er wel/niet in; schuift mee met elke
  bevestigde bouwstap (zie Fase 4, stap 6).
- Een **korte uitleg** van de strategie en het plan.
- **Inputs-tabel** — kolommen `Input | Default | Betekenis`.
- Een verwijzing naar `ROADMAP.md`; de roadmap zelf staat **niet** in de README.

**`ROADMAP.md`** — hóe de EA wordt opgebouwd (vaste template, zie
`references/roadmap-template.md`):
- **Status-overzicht**: tabel `Versie | Doel (één zin) | Status`, status loopt mee
  (`gepland` -> `in bouw` -> `klaar`).
- **Functie-overzicht**: tabel `Functie | Signatuur | Doel (één zin) | In versie | Bron`
  direct ná het status-overzicht — **alle** functies van alle geplande versies bij elkaar
  (nieuw én building block, kolom `Bron` = `nieuw` / `building block` / `ontester-include`).
  Zo ziet Ramon in één oogopslag welke soort functies er komen, nog vóór er gebouwd wordt.
  Nieuwe inzichten = nieuwe rijen onderaan; bestaande rijen niet stilletjes wijzigen.
- **Per versie een eigen sectie** met de **letterlijke code-snippets/modules** die die
  versie toevoegt: globale variabelen, functies (met signatuur), inputs en de kern-snippet
  als codeblok. Zo zie je precies hoe de EA snippet voor snippet groeit.

README + ROADMAP zijn samen de gedeelde waarheid; elke bouwstap houdt beide bij.
Regels voor de roadmap:
- **Stapgrootte (belangrijkste regel):** één versie = precies één van: één nieuwe functie, één
  inputs-groep, óf één wiring-wijziging in bestaande functies — nooit meerdere tegelijk. De
  knip komt uit de bouwstenen-lijst van Fase 2; elke bouwsteen wordt 1–2 roadmap-versies.
- **Sizetest per versie** (zo nee -> splitsen): kan ik de stap in één zin uitleggen? bevat de
  stap exact één nieuw concept? past de kern-snippet op één scherm?
- **v0.0.0 is altijd het skeleton** — includes, inputs, lees-/log-logica; **nooit**
  handelslogica.
- **Expliciet niet:** entry + stop + take-profit in één versie; filter (nieuws/magic) én
  handelslogica in één versie; "het kan toch in één keer" is geen argument.
- Oplopende versienummers volgens CONTEXT.md §3: MAJOR = fundamenteel andere strategie
  (aparte bucket), MINOR = nieuw onderdeel/snippet dat oud gedrag behoudt, PATCH = bugfix.
- Bij elke bouwstap alleen de status van de betreffende regel bijwerken
  (`gepland` -> `in bouw` -> `klaar`); nieuwe inzichten worden een nieuwe versie-sectie,
  bestaande secties niet stilletjes herschrijven.
- **Slotcheck:** de status-tabel moet lopen als een opbouwplan — elke regel een doel van
  precies één zin; een regel die twee dingen beschrijft, wordt vóór het bouwen gesplitst.

**Bij een MAJOR-bump** (fundamenteel andere strategie): nieuw bestand met nieuw MAJOR-nummer
in dezelfde EA-map; de nieuwe bucket krijgt een eigen done-register en een eigen status-blok
in de roadmap; oude buckets en oude versie-bestanden blijven onaangetast.

## Fase 4 — Incrementeel bouwen (het hart)

De EA groeit **één gepland onderdeel per stap**, in deze volgorde:

1. Kies het eerstvolgende roadmap-doel en zet de status van die regel in het ROADMAP-document op `in bouw`.
2. Schrijf **slechts dat ene onderdeel** als code-snippet: bv. alleen een nieuwe inputs-groep,
   óf één helper-functie, óf alleen de OnTick-wiring — niet meerdere dingen tegelijk.
3. Leg in één à twee zinnen uit wat je doet en waarom.
4. Schrijf het als **nieuw versienummer** (`_V.0.0.0` → `_V.0.1.0` → ...) volgens CONTEXT.md §3:
   een nieuw onderdeel/snippet = **MINOR** (toevoeging die oud gedrag behoudt, deelt de bucket),
   een correctie erop = **PATCH** (bugfix, deelt de bucket), een fundamenteel andere strategie =
   **MAJOR** (aparte bucket). `#property version "1.00"`, en de punt ná de V in de bestandsnaam.
5. Input-gewijzigde stap → werk `EA_InputValues` (Naam=Waarde, komma's, declaratievolgorde) én
   `Ontester_CurrentCombo()` (zelfde volgorde, puntkomma's) **exact synchroon** bij; de twee
   ontester-inputs horen níet in `EA_InputValues` (ze komen uit de include).
6. **Checkpoint — harde stop:** eindig de beurt ná élke bouwstap met een checkpointvraag en
   bouw niet verder totdat Ramon bevestigt — ook niet als de stap klein was, ook niet als de
   volgende stap "logisch" volgt. Vaste vorm van de vraag (kort): wat de stap deed (1–2
   zinnen) + het compile-resultaat + *"Door naar v0.x.y (<doel>), of eerst bijsturen?"* Pas ná
   bevestiging: de regel op `klaar` in het ROADMAP-document én de `Status:`-regel in de README
   meebewegen. Doortrappen is precies de fout die deze workflow moet voorkomen: kleine,
   bevestigde stappen zijn fouten vroeg te vangen.

Weersta de neiging om extra logica "nog even snel" mee te nemen: één compacte, leesbare stap is
makkelijker te beoordelen én te corrigeren dan een grote slok code.

### Nieuwe EA — bootstrap-checklist (details: mql5-onboarding / CONTEXT.md §4)

1. Kopieer `Main.RamonEA/OntesterTemplate/` naar de nieuwe EA-map.
2. Vervang `VOORBEELDSTRATEGIE` in het `.mq5`.
3. Ontester-include = het gedeelde integration-block
   `..\MainFunctionBuildingBlocks\Blocks\Ontester_V.0.0.9.mqh`, ná de inputs en met
   `#define EA_InputValues` er vóór (CODEREGELS §6). Kopieer je vanuit OntesterTemplate
   (die heeft nog een lokale kopie), vervang de lokale ontester-include dan door dit
   block — geen eigen lokale ontester-kopie in de EA-map.
4. Houd `EA_InputValues` + `Ontester_CurrentCombo()` synchroon met de inputs (stap 5 hierboven);
   de twee ontester-inputs horen níet in `EA_InputValues`.
5. Definieer **nooit zelf** `OnTester*`-handlers — de include levert ze.

## Compileren & opleveren

- Compileer **precies het nieuwe bestand** (headless, per bouwstap):

  ```
  "C:\Program Files\MetaTrader 5\metaeditor64.exe" /compile:"<pad>\<Naam>_V.x.y.z.mq5" /log:"<pad>\compile.log"
  ```

  Staat de exe ergens anders (bijv. een MetaTrader 5 EX-installatie)? Zoek op de
  standaardlocaties, anders vraag het aan Ramon.
- **Lees het logbestand** en check letterlijk op `0 errors, 0 warnings`; controleer óók dat de
  `.ex5` naast het nieuwe `.mq5` is verschenen. Alleen een getal melden zonder het log gelezen
  te hebben telt niet als gecompileerd.
- **Herstel-loop:** fouten fixen -> opnieuw compileren, max ~3 pogingen; lukt het daarna niet,
  stop dan en toon de letterlijke foutmelding aan Ramon.
- Het compile-resultaat hoort in de checkpointvraag van Fase 4 (stap 6).
- Nieuwe bestanden/mappen maken, bestaande aanpassen — maar **nooit zelf** `git commit`/`git push`
  (Ramon uploadt met `save.bat` / `save.sh`).
- Commentaar en log-berichten in het Nederlands; de strategie-uitleg bovenaan in het header-blok.

## Voorbeeld van groeien per versie

Het generieke voorbeeldplan in `references/roadmap-template.md` laat de werkwijze zien:
v0.0.0 alleen het skeleton, daarna één functie of inputs-groep per versie, elke bouwstap
door de gebruiker bevestigd. Bestaat er in de repo een echte EA die zo is gebouwd (README +
ROADMAP per versie)? Gebruik die map dan als levend voorbeeld — maar controleer eerst dat
de map daadwerkelijk bestaat (verwijzingen zijn context, geen opdracht).