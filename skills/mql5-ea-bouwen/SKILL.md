---
name: mql5-ea-bouwen
description: "Bouwt een MQL5 Expert Advisor (EA) in Ramon's repo op de vaste 'plan eerst, bouw daarna in kleine stappen'-manier: eerst de code-algemeen schetsen (modules, dataflow, inputs), dat plan als README.md in de EA-map vastleggen, en de EA dan INTERACTIEF versie voor versie opbouwen via kleine code-snippets (per stap een nieuw _V.x.y.z-bestand + checkpoint). Gebruik dit skill wanneer Ramon een nieuwe strategie 'in code wil zetten', een EA wil bouwen of opzetten, of een bestaande EA stap voor stap wil uitbreiden (trailing stop, nieuwsfilter, entry-logica, enz.) — ook als hij alleen maar een handelsidee beschrijft en niet letterlijk om een plan of een build vraagt. Werkt samen met mql5-onboarding (laadt de huisregels); dit skill levert de plan+build-workflow erbovenop."
---

# MQL5 EA-bouwen — plan eerst, bouw in kleine stappen

Dit skill begeleidt de vaste "Ramon-werkwijze" voor het klaarmaken van een EA.
De kern: **eerst het algemeen plaatje en een plan in de README, dán de code — en die
code groeit één overzichtelijk onderdeel per stap**, versie voor versie. Dit is bewust
anders dan alles in één berg kloppen: een EA is makkelijk verkeerd te bouwen, en kleine,
begrepen stappen zijn controleerbaar en corrigeerbaar. De README met het plan is de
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
`OntesterTemplate/README_ontester_template.md`. Referentie van "groeien per versie":
`Main.RamonEA/FractalBreakOfStructure/` — plan in de README, één doel per versienummer.

## Fase 1 — Intentie vastleggen

Stel kort vast, als het niet al in de vraag zit:

- **Strategienaam** (+ gewenste mapnaam)
- **Tijdframe(s)**
- **Handelsplan** — elke stap in mensentaal: signaal, entry, stop, take-profit, money-management
- **Extra eisen** — nieuwsfilter, trailing stop, OnTester voor Darwinex, enz.

Onklaarheid: vraag door, óf stel de veiligste aanname voor zodat Ramon alleen maar hoeft te
bevestigen. Maak het hem makkelijk om "ja" te zeggen.

## Fase 2 — Architectuur schetsen (algemeen plaatje, vóór code)

Beschrijf beknopt in het Nederlands hoe de code eruit zal zien, vóór je iets schrijft:

- **Modules/functies** — welke handteken-functies en welke bouwstenen
  (`IsNewBar`, `CountOpenPositions`, `NormalizePrice`, `CalcLot`) dienen waar.
- **Dataflow** — welke informatie (indicator, al-gesloten bar) de logica voedt; reageren op
  elke tick of op een nieuwe bar.
- **Inputs** — de voorziene input-groepen, met `Inp`-prefix.
- **Ontester** — wordt dit een backtest-EA (ontester-hooks meenemen) of een losse EA?

Doel: Ramon herkent zijn strategie erin en kan fouten vóóraf herstellen. Geen essays — een
kort, scherp overzicht.

## Fase 3 — Plan naar README + apart ROADMAP-document

Schrijf in `Main.RamonEA/<Naam>/` **twee** documenten:

**`README.md`** — wát de EA is (vaste vorm, zie FractalBreakOfStructure):
- **Status** bovenaan — welke versie staat klaar, wat zit er wel/niet in.
- Een **korte uitleg** van de strategie en het plan.
- **Inputs-tabel** — kolommen `Input | Default | Betekenis`.
- Een verwijzing naar `ROADMAP.md`; de roadmap zelf staat **niet** in de README.

**`ROADMAP.md`** — hóe de EA wordt opgebouwd (vaste template, zie
`references/roadmap-template.md`):
- **Status-overzicht**: tabel `Versie | Doel (één zin) | Status`, status loopt mee
  (`gepland` -> `in bouw` -> `klaar`).
- **Per versie een eigen sectie** met de **letterlijke code-snippets/modules** die die
  versie toevoegt: globale variabelen, functies (met signatuur), inputs en de kern-snippet
  als codeblok. Zo zie je precies hoe de EA snippet voor snippet groeit.

README + ROADMAP zijn samen de gedeelde waarheid; elke bouwstap houdt beide bij.
Regels voor de roadmap:
- Eén versie = één bouwbaar onderdeel / één code-snippet (net zo groot als één Fase-4-stap).
- Oplopende versienummers volgens CONTEXT.md §3: MAJOR = fundamenteel andere strategie
  (aparte bucket), MINOR = nieuw onderdeel/snippet dat oud gedrag behoudt, PATCH = bugfix.
- Bij elke bouwstap alleen de status van de betreffende regel bijwerken
  (`gepland` -> `in bouw` -> `klaar`); nieuwe inzichten worden een nieuwe versie-sectie,
  bestaande secties niet stilletjes herschrijven.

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
6. **Checkpoint:** stop en vraag of Ramon door wil of wil bijsturen. Niet doorratelen naar de
   volgende stap zonder bevestiging. Zet de regel na bevestiging op `klaar` in het ROADMAP-document.

Weersta de neiging om extra logica "nog even snel" mee te nemen: één compacte, leesbare stap is
makkelijker te beoordelen én te corrigeren dan een grote slok code.

## Compileren & opleveren

- Compileren in MetaEditor (headless) en het resultaat melden: **"0 errors, 0 warnings"**.
- Nieuwe bestanden/mappen maken, bestaande aanpassen — maar **nooit zelf** `git commit`/`git push`
  (Ramon uploadt met `save.bat` / `save.sh`).
- Commentaar en log-berichten in het Nederlands; de strategie-uitleg bovenaan in het header-blok.

## Voorbeeld van groeien per versie

`Main.RamonEA/FractalBreakOfStructure/` is een één-op-één voorbeeld van deze werkwijze:
`v0.0.0` bevatte alleen het fractal-deel (README-status "schoon begin"), en volgende versies
bouwden daar stap voor stap swing-levels → break-detectie → entries op, telkens als een nieuwe
versie, elk bevestigd bij de gebruiker.