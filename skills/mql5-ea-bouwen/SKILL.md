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

**Regels laden.** Volg de laadstap van `mql5-onboarding`: lees CONTEXT.md en CODEREGELS.md
live (ze kunnen gewijzigd zijn).

## Fase 1 — Bepaal waar je staat (route kiezen)

**Bepaal waar je staat — dat bepaalt welke fases je doet.** Kijk op schijf in
`Main.RamonEA/` (gok niet). Beoordeel dat in **twee losse stappen**: eerst de
**plan-situatie** (hoe ver is README + ROADMAP?) en daarna de **code-situatie**
(welke code staat er al?). Dat onderscheid is belangrijk, omdat de map al kan bestaan
terwijl het plan nog niet af is — en omgekeerd kan het plan af zijn terwijl er nog geen
code gebouwd is.

**Stap 1 — plan-situatie:** hoe ver is het plan (README + ROADMAP)?

- **A1 — Plan beginnen**
  - **Herken:** map `Main.RamonEA/<Naam>/` of `ROADMAP.md` bestaat nog niet.
  - **Doe:** het plan móét eerst: volledige route Fase 2-4 (intentie,
    architectuur-schets, README + ROADMAP schrijven). Nóg géén code — code komt pas
    als het plan compleet is en Ramon het heeft bevestigd.
- **A2 — Plan verder schrijven**
  - **Herken:** map + `ROADMAP.md` bestaan, maar het plan is nog niet compleet
    (bv. lege versie-secties, "..."-placeholders, functie-overzicht niet compleet,
    "Zo werkt de EA" ontbreekt, of de plan-status staat op `in opstelling`).
  - **Doe:** het plan afmaken vóór het bouwen: Fase 3-4 hervatten
    (architectuur-schets + ontbrekende secties van `references/roadmap-template.md`
    aanvullen), bestaande secties niet stilletjes herschrijven. Nóg géén code.
- **A3 — Plan compleet**
  - **Herken:** map + `ROADMAP.md` bestaan én het plan voldoet aan de template
    (Status-sectie, functie-overzicht, per-versie secties, "Zo werkt de EA"),
    de plan-status staat op `compleet` en de bouw-tabel heeft regels
    `gepland` of `in bouw`.
  - **Doe:** plan is gereed → **verwijs door naar Fase 5** (code bouwen) en beoordeel
    daarvoor de code-situatie in stap 2 hieronder. Géén nieuwe Fase 2-4 en géén nieuw
    plan herschrijven.

**Stap 2 — code-situatie:** welke code staat er al (alleen relevant bij A3)?

- **B1 — Nog geen code (of alléén het skeleton)**
  - **Herken:** nog geen `_V.`-bestand in de EA-map, óf alléén het skeleton v0.0.0
    (gebouwd en op `klaar` in de bouw-tabel).
  - **Doe in Fase 5:** alléén het skeleton aanwezig? Bouw het niet opnieuw — ga direct
    verder met de eerstvolgende `gepland`-regel (zoals bij B2). Nog géén code? Bouw
    vanaf het begin het v0.0.0-skeleton. Startpunt:
    **backtest-EA** → kopieer `Main.RamonEA/OntesterTemplate/` en lees
    `OntesterTemplate/README_ontester_template.md`; **losse EA** (zonder ontester) →
    nieuwste `Template_Default_*` of `ReferentieTemplate_*` zónder ontester (zie
    `MainFunctionBuildingBlocks/Templates/README.md`). Bootstrap-checklist bij Fase 5
    volgen.
- **B2 — Bouw onderbroken**
  - **Herken:** er staat een regel op `in bouw` in de bouw-tabel.
  - **Doe in Fase 5:** de onderbroken stap eerst afmaken (compileren + checkpoint) —
    bestaat het werk van die stap al op schijf (bv. stop na bevestiging maar vóór het
    wegschrijven)? Werk dan alléén status + logboek bij en stel de checkpointvraag:
    codeer niet opnieuw. Pas daarna iets nieuws oppakken. Bepaal het hoogste `_V.`-bestand op schijf
    (CODEREGELS §1); ga verder met het onderdeel dat Ramon aanwijst, anders met de
    eerstvolgende `gepland`-regel.
- **B3 — Alles klaar / uitbreiden**
  - **Herken:** alles `klaar`; Ramon wil iets nieuws.
  - **Doe in Fase 5:** uitbreiding plannen als 1-2 nieuwe roadmap-versies: nieuwe
    versie-sectie **onderaan** de ROADMAP (bestaande secties niet herschrijven).
    Daarna bouwen als in Fase 5, met dezelfde stapgrootte en checkpoints.

**Plan altijd compleet vóór code:** zit je in A1 of A2, ga dan niet lukraak door naar Fase 5 —
maak eerst het plan af (A2) of schrijf het (A1) en laat Ramon het bevestigen. Pas bij A3
verwijs je door naar Fase 5.

**Route-bevestiging (checkpoint):** vat de situatie en de gekozen route in één zin samen
(voorbeeld: *"nieuwe EA `<Naam>`: plan beginnen (A1), volledige route Fase 2-4, nog geen code"*;
of *"doorbouwen op `<Naam>`: plan compleet (A3) + v0.3.0 klaar (B2), door in Fase 5; Ramon
wijst de eerstvolgende stap aan (`gepland` = v0.x.y)"*) en wacht op bevestiging van Ramon vóórdat je
verdergaat — zelfde discipline als de checkpointvraag in Fase 5, stap 5.

## Fase 2 — Intentie vastleggen

Deze fase verzamelt de **grondstof voor de README + ROADMAP** die pas in **Fase 4** worden
geschreven — in deze fase zelf wordt nog géén bestand aangemaakt.

Stel kort vast, als het niet al in de vraag zit:

- **Strategienaam** (+ gewenste mapnaam) → kop van de README + de EA-map
- **Handelsplan** — elke stap in mensentaal: signaal, entry, stop, take-profit,
  money-management → "korte uitleg" in de README en "Zo werkt de EA" in de ROADMAP
- **Extra eisen** — nieuwsfilter, trailing stop, OnTester voor Darwinex, enz. →
  eigen versie-regels in de ROADMAP + inputs in de README

**Doe-criterium (vóór Fase 3):** ga pas door naar Fase 3 als elk punt door Ramon is
bevestigd óf expliciet als "later beslissen" gemarkeerd. Ontbreekt een punt dat Fase 3
onmogelijk maakt (bv. geen handelsplan), vraag het dan gebundeld in één keer
(met een streef-antwoord per vraag) in plaats van verspreid over de beurt.

Onklaarheid: vraag door. Een aanname voorstellen mag alléén als Ramon die richting zelf
heeft geopperd of bevestigd ("bedoel je X, zoals je net zei?") — maak het hem zo makkelijk
mogelijk om "ja" te zeggen. Verzin nooit zelf een strategie: verwijzingen in de docs,
recent gewijzigde bestanden (bv. een nieuwe indicator) en voorbeeld-mappen zijn context,
geen opdracht.

## Fase 3 — Architectuur schetsen (algemeen plaatje, vóór code)

Beschrijf in het Nederlands **volledig en specifiek** hoe de code eruit zal zien, vóór je
iets schrijft — wat hier staat, is wat er later gebouwd wordt:

- **Modules/functies** — volledige functielijst, per functie: naam, volledige signatuur
  (return-type + parameters met types), doel in één zin; nieuwe functies én hergebruikte
  bouwstenen (`IsNewBar`, `CountOpenPositions`, `NormalizePrice`, `CalcLot`). Per nieuwe
  functie óók: welke inputs/hulpvariabelen hij leest en wat hij teruggeeft of bijwerkt.
- **Dataflow** — als genummerde stappen, concreet: welke indicator (met buffer-index), op
  welke bar (gesloten of lopend), welke waarde naar welke functie gaat, en tick-gestuurd of
  per nieuwe bar.
- **Inputs** — per input: naam (`Inp`-prefix), type, default-waarde, en in één zin wat hij
  doet.
- **Ontester** — backtest-EA (ontester-hooks meenemen) of losse EA, met een korte motivatie
  voor de keuze.

Specifiek betekent níet langdradig: elk element is concreet en compleet, zonder verhaal
eromheen. Onbepaalde woorden ("enz.", "eventueel", "later") horen hier niet thuis — is iets
nog niet besloten, markeer het dan expliciet als open vraag voor Ramon.

Sluit Fase 3 af met de **bouwstenen-knip**: verdeel de strategie in een genummerde lijst van
bouwstenen in mensentaal ("fractals lezen en loggen", "break detecteren en loggen", "entry
plaatsen", "trailing stop"). Dit is de concept-indeling waar de roadmap-versies in Fase 4 uit
volgen — nog zonder versienummers. Toets elke bouwsteen aan de **sizetest** in
references/roadmap-template.md (stapgrootte-regel + drie vragen); knip door wat te groot is.

## Fase 4 — Plan naar README + apart ROADMAP-document

Schrijf in `Main.RamonEA/<Naam>/` **twee** documenten:

**`README.md`** (wát de EA is) en **`ROADMAP.md`** (hóe hij wordt opgebouwd) — beide in
de vaste vorm uit `references/roadmap-template.md` (de enige bron voor de inhoud van
beide documenten). **Lees die template vóór het schrijven en volg hem letterlijk**:
README = status-pointer, korte uitleg, inputs-tabel, verwijzing naar de ROADMAP;
ROADMAP = Status-sectie, "Zo werkt de EA", Functie-overzicht, per-versie secties met
letterlijke snippets, Logboek. Houd bij allebei de regels van de template aan (stap-
grootte-regel, v0.0.0-skeleton, versienummers volgens CODEREGELS.md §1, status en
logboek alleen ná bevestiging, slotcheck).

**Checkpoint:** leg beide documenten voor aan Ramon en ga niet eerder door naar Fase 5
dan na zijn bevestiging; zet de plan-status pas op `compleet` (met datum) als hij
akkoord is.

README + ROADMAP zijn samen de gedeelde waarheid; per bouwstap schuift de Status-sectie
van de ROADMAP mee, de README alleen als inputs of uitleg veranderen.

## Fase 5 — Incrementeel bouwen (het hart)

De EA groeit **één onderdeel per stap** — Ramon bepaalt wát er gebouwd wordt; alles wat
code wordt, staat eerst in de roadmap. In deze volgorde:

1. Bouw het onderdeel dat **Ramon aanwijst** (wijst hij niets aan, neem dan het
   eerstvolgende geplande); zet in de Status-sectie van het ROADMAP-document de
   betreffende bouw-regel op `in bouw`.
2. Schrijf **slechts dat ene onderdeel** als code-snippet: bv. alleen een nieuwe inputs-groep,
   óf één helper-functie, óf alleen de OnTick-wiring — niet meerdere dingen tegelijk.
3. Leg in één à twee zinnen uit wat je doet en waarom.
4. Schrijf het als **nieuw versienummer** (`_V.0.0.0` → `_V.0.1.0` → ...) volgens CODEREGELS.md §1:
   een nieuw onderdeel/snippet = **MINOR** (toevoeging die oud gedrag behoudt, deelt de bucket),
   een correctie erop = **PATCH** (bugfix, deelt de bucket), een fundamenteel andere strategie =
   **MAJOR** (aparte bucket). Let op de **punt ná de V** in de bestandsnaam.
5. **Checkpoint — harde stop:** eindig de beurt ná élke bouwstap met een checkpointvraag en
   bouw niet verder totdat Ramon bevestigt — ook niet als de stap klein was, ook niet als de
   volgende stap "logisch" volgt. Vaste vorm van de vraag (kort): wat de stap deed (1–2
   zinnen) + het compile-resultaat + *"Door (Ramon kiest de volgende stap), of eerst bijsturen?"* Pas ná
   bevestiging: in het ROADMAP-document de regel op `klaar` in de Status-sectie zetten, en
   voeg **één logboek-regel** (`Datum | Versie | Wijziging`) onderaan het logboek toe. Doortrappen is precies de fout die deze workflow moet voorkomen: kleine,
   bevestigde stappen zijn fouten vroeg te vangen.

**Wens buiten de roadmap om?** Ramon mag elk moment een onderdeel laten toevoegen dat niet
in de roadmap staat: maak dan eerst een nieuwe versie-sectie **onderaan** de ROADMAP
(zelfde vaste vorm, zelfde stapgrootte-regel), laat Ramon die bevestigen, en bouw daarna
pas. Niets wordt gecodeerd zonder roadmap-regel — het plan-first-beginsel blijft gelden.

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
4. Definieer **nooit zelf** `OnTester*`-handlers — de include levert ze.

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
- Het compile-resultaat hoort in de checkpointvraag van Fase 5 (stap 5).
- Nieuwe bestanden/mappen maken, bestaande aanpassen — maar **nooit zelf** `git commit`/`git push`
  (Ramon uploadt met `save.bat` / `save.sh`).
- Commentaar en log-berichten in het Nederlands; de strategie-uitleg bovenaan in het header-blok.

## Voorbeeld van groeien per versie

Het generieke voorbeeldplan in `references/roadmap-template.md` laat de werkwijze zien:
v0.0.0 alleen het skeleton, daarna één functie of inputs-groep per versie, elke bouwstap
door de gebruiker bevestigd. Bestaat er in de repo een echte EA die zo is gebouwd (README +
ROADMAP per versie)? Gebruik die map dan als levend voorbeeld — maar controleer eerst dat
de map daadwerkelijk bestaat (verwijzingen zijn context, geen opdracht).