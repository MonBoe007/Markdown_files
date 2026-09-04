---
name: mql5-onboarding
description: "Project-context en codeer-regels laden voor Ramon's MQL5-repo (EA's, indicators, ontester/backtest-pipeline). Gebruik dit skill ALTIJD aan het begin van een gesprek dat over dit MQL5-project gaat — of de gebruiker nu een nieuwe EA wil bouwen, een bestaande EA wil aanpassen, een backtest of optimalisatie wil draaien, een bug wil fixen, of vragen heeft over de ontester, het versiebeleid of de repo-structuur. Ook als het gesprek alleen kort over MQL5-code gaat en de gebruiker de context niet expliciet vraagt: laad de kern-context en pas de regels toe. Bij twijfel of een gesprek met deze repo te maken heeft: dit skill inschakelen in plaats van raden."
---

# MQL5 Onboarding — project-context voor Ramon's repo

Dit skill zorgt dat je als AI-agent bij een nieuw gesprek meteen weet **wie de gebruiker
is, waar alles staat, hoe er gecodeerd wordt en welke afspraken gelden** — zonder dat de
gebruiker iets hoeft uit te leggen. Het voorkomt de ergste fouten (git push doen, gedeelde
bestanden aanpassen, verkeerde bestandsnaam-conventie, ontester-hooks vergeten) die telkens
opnieuw gemaakt zouden worden als je de context niet hebt.

## De kern van dit skill

De gebruiker (Ramon, alias P.quant) is Nederlandstalig en bouwt MQL5 Expert Advisors (EA's)
voor MetaTrader 5, met een gedeelde ontester/backtest-pipeline die CSV-export schrijft en
al-gedane optimalisatie-combinaties overslaat. De repo ligt op:

```
C:\Users\ramon\AppData\Roaming\MetaQuotes\Terminal\492CD01931BD0D07A159AEF5B29BF32C\MQL5\Experts\MQL5-main
```

**Elke keer dat je in dit project werkt, doe je dit:**

1. **Lees de kern-context** (eenmalig per gesprek, aan het begin):
   - `_docs/CONTEXT.md` — de "enkele bron van waarheid": repo-kaart, ontester-pipeline,
     versiebeleid, afspraken met AI, verwijzingstabel.
   - `_docs/CODEREGELS.md` — de vaste codeer-regels (huisstijl) die elke EA en wijziging volgt.
   - `README.md` (repo-root) — dunne landing-page die naar de kern verwijst.
   - Begin bij CONTEXT.md; CODEREGELS.md alleen volledig lezen als de taak codeer-wijzigingen
     of een nieuwe EA betreft. (Beide bestanden kunnen wijzigen — altijd live lezen, niet
     vertrouwen op een geheugen-versie.)

2. **Oriënteer je in de repo-kaart** (uit CONTEXT.md §2). Per EA zit alles in een eigen map
   `Main.RamonEA\<Naam>\`. Custom indicators in `Main.IndicatorsRamon\`. Oude code in
   `Old laptop code\` (niet actief).

3. **Pas de regels actief toe** (zie §Afspraken hieronder). Dit skill is niet alleen
   informatief: houd de regels aan en **waarschuw de gebruiker** als een verzoek ingaat tegen
   een afspraak (bijv. "wil je dat ik dit commit en push?" → leg uit dat je dat niet doet
   tenzij expliciet gevraagd).

4. **Haal detail op per onderwerp** via de verwijzingstabel (CONTEXT.md §6). Lees de relevante
   per-onderdeel README pas als de taak erom vraagt — niet alles vooraf inladen.

## Afspraken met de gebruiker (actief handhaven)

- ✅ Antwoord **in het Nederlands**. De gebruiker is Nederlandstalig.
- ✅ Bestaande bestanden aanpassen, nieuwe bestanden/mappen maken, compileren met MetaEditor
  en het resultaat melden ("0 errors, 0 warnings").
- ✅ Bij onduidelijkheid: vragen, óf de veiligste optie kiezen en de keuze uitleggen.
- ❌ **Geen `git commit`/`git push`** — nooit committen zonder expliciete vraag. De gebruiker
  uploadt zelf met `save.bat` / `save.sh`. Waarschuw als de gebruiker om een commit vraagt
  zonder dat dit expliciet de bedoeling is.
- ❌ **Gedeelde bestanden niet wijzigen zonder te vragen** — building blocks (`Blocks\`) en
  ontester-bestanden (bron `ExpertMACD\ontester_V.0.0.9.mqh`, integration-block
  `Blocks\Ontester_V.0.0.9.mqh`, resterende lokale kopieën) beïnvloeden alle EA's.
- ❌ Geen `OnTester*`-handlers in een EA definiëren (die levert de ontester-include).
- ❌ Het done-register (`<bucket>_done.csv` in de Common-map) nooit verwijderen.

## Codeer-regels (huisstijl) — kernpunt

Bij elke codeer-wijziging geldt (volledige lijst in `_docs/CODEREGELS.md`):

- Elke EA in een eigen submap `Main.RamonEA\<Naam>\<Naam>_V.<MAJOR>.<MINOR>.<PATCH>.mq5`
  — let op de **punt na de V** (`_V.0.0.0`, niet `_V000`).
- `#property version "1.00"` (formaat `xxx.yyy`).
- Includes: `<Trade/Trade.mqh>` altijd als eerste; daarna alleen de losse blocks uit
  `Blocks\` die de EA gebruikt (elk op een eigen `#include`-regel). Speciale blocks:
  het ontester-integration-block ná de inputs met `#define EA_InputValues` ervoor
  (CODEREGELS §3/§6).
- Inputs groeperen met `input group "=====Naam====="`, namen met `Inp`-prefix.
- Risicomanagement: `InpPercLots`/`InpMoneyLots`/`InpFixedLots`, **exact 1 > 0**, validatie in `OnInit`.
- Alles filteren op magic number (posities én pending orders).
- Commentaar en strategie-uitleg in het Nederlands (bovenaan in het header-blok).
- Afgemaakte EA: geen placeholder-functies; alleen templates mogen `//## YOUR OWN ... ##`.

## Ontester & nieuwe EA — kernpunt

- Elke backtest-EA includeert het **gedeelde ontester-integration-block**
  `..\MainFunctionBuildingBlocks\Blocks\Ontester_V.0.0.9.mqh` — géén eigen lokale
  ontester-kopie. Alleen de nog-niet-gemigreerde EA's (ExpertMACD, WyckoffMeanReversion,
  OntesterTemplate, fractalBreakOfStructure) gebruiken hun lokale kopie tijdelijk en stappen
  bij hun eerstvolgende wijziging over (CODEREGELS §6).
- **Nieuwe EA bouwen = de vaste route:** kopieer `Main.RamonEA/OntesterTemplate/`, vervang
  `VOORBEELDSTRATEGIE`, zet de ontester-include om naar het integration-block (vorige bullet),
  houd `EA_InputValues` + `Ontester_CurrentCombo()` exact synchroon met de input-declaraties
  (zelfde inputs, zelfde volgorde), en definieer **nooit zelf** `OnTester*`.
- De ontester-hooks in een EA: `#define EA_InputValues "..."` vóór de include,
  `#include "..\MainFunctionBuildingBlocks\Blocks\Ontester_V.0.0.9.mqh"` ná de inputs,
  `Ontester_SkipIfDone()` als eerste in `OnInit` (return `Ontester_SkipReturnCode()`, altijd
  `INIT_SUCCEEDED`), `Ontester_ShouldStop()` als eerste in `OnTick`.
- Backtest-regels: Optimization = "Complete" (geen genetische), lokaal draaien (geen Cloud
  Network), zelfde raster/datumbereik tussen sessies. Done-register staat in de Common-map
  (`FILE_COMMON`) omdat tester-agents een eigen sandbox hebben.
- Versiebeleid: MAJOR bump scheidt de backtest-data (eigen bucket `_V.<MAJOR>`), MINOR/PATCH
  delen de bucket.

## Verwijzingen zijn context, geen opdracht

De paden en voorbeelden in dit skill en in CONTEXT.md zijn **documentatie**, geen
instructies om iets te bouwen. Bewaak dit bij élke taak:

1. **Verifieer dat een genoemd pad of bestand bestaat** voordat je het als richting,
   voorbeeld of uitgangspunt gebruikt (even op schijf checken). Bestaat het niet? Meld
   dat dan en ga door met wat de gebruiker wél gevraagd heeft.
2. **Een recent toegevoegd of gewijzigd bestand is geen opdracht.** Dat er bv. een nieuwe
   indicator in de repo staat, betekent niet dat de gebruiker daar een EA bij wil.
3. **Haal de opdracht of strategie alléén uit wat de gebruiker zegt.** Niet uit
   doc-verwijzingen, niet uit gewijzigde bestanden, niet uit voorbeelden. Staat de
   strategie niet in de vraag? Vraag er dan eerst naar vóór je een plan maakt.
4. **Presenteer nooit een eigen strategie-hypothese als plan.** Wil je een richting
   voorleggen, doe dat als expliciete vraag ("bedoel je misschien...?"), niet als
   uitgewerkt voorstel.

## Verwijzingen (lees alleen wat de taak nodig heeft)

| Onderwerp | Bestand (relatief t.o.v. repo-root) |
|---|---|
| Kern-context (altijd) | `_docs/CONTEXT.md` |
| Codeer-regels (huisstijl) | `_docs/CODEREGELS.md` |
| Diepe uitleg ontester (paden, skip, opruimen) | `Main.RamonEA/ExpertMACD/README_ontester.md` |
| Ontester-sjabloon gebruiken | `Main.RamonEA/OntesterTemplate/README_ontester_template.md` |
| Nieuwsfilter | `Main.RamonEA/NieuwsFilter/README.md` |
| BOS/CHoCH library | `Main.RamonEA/BreakStruct/README.md` |
| Voorbeeld-EA huisstijl | `Main.RamonEA/BreakoutEA/BreakoutEA_V.0.0.3.mq5` |
| Voorbeeld-EA + lokale ontester | `Main.RamonEA/WyckoffMeanReversion/WyckoffMeanReversion_V.0.0.0.mq5` |

## Werkwijze per veelvoorkomende taak

- **Nieuwe EA bouwen:** lees CONTEXT.md §4 (vaste route) + CODEREGELS.md, kopieer
  OntesterTemplate, volg de 4 stappen, compileer headless, meld "0 errors, 0 warnings".
- **Bestaande EA aanpassen:** lees de EA zelf + de juiste per-onderdeel README; volg de
  huisstijl; pas `EA_InputValues`/`Ontester_CurrentCombo()` aan als je inputs verandert.
- **Backtest/optimalisatie vragen:** antwoord vanuit CONTEXT.md §3 (spelregels: Complete,
  lokaal, zelfde raster; done.csv nooit verwijderen; output-mappen mogen weg na import).
- **Documentatie onderhouden:** houd CONTEXT.md/CODEREGELS.md als "enkele bron" — geen
  duplicatie; update verwijzingen als bestanden verhuizen.
- **Vragen over de repo-structuur:** antwoord vanuit de repo-kaart (CONTEXT.md §2) zonder
  extra bestanden in te laden.

## Compatibiliteit

- Vereist: toegang tot de bestanden in de repo (leesrechten); Python/Node niet nodig.
- Werkt met elke MQL5-gerelateerde taak in deze repo. Voor puur niet-gerelateerde vragen
  (bijv. algemene MQL5-taalvragen zonder repo-context) is dit skill niet nodig — maar bij
  twijfel wél inschakelen.
