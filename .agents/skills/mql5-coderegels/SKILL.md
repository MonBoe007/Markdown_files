---
name: mql5-coderegels
description: "Codeerregels bijhouden voor Ramon's MQL5-repo: houdt _docs/CODEREGELS.md (en de samenvatting in _docs/CONTEXT.md §4) synchroon met hoe er daadwerkelijk gecodeerd wordt. Gebruik dit skill na afloop van codeer-wijzigingen in de repo (nieuwe EA, EA-aanpassing, refactor) en bij vragen over de regels: controleer of de code nieuwe, consistente patronen vertoont die nog niet in de regels staan, stel regel-wijzigingen voor en werk de regels alleen bij na expliciete bevestiging van Ramon. Werkt samen met het mql5-onboarding skill: dat laadt en past de regels toe, dit skill houdt ze actueel. Bij twijfel of de regels nog kloppen: dit skill inschakelen in plaats van raden."
---

# MQL5 Codeerregels — de regels actueel houden

Dit skill zorgt dat **`_docs/CODEREGELS.md`** (de gezaghebbende huisstijl) en de korte
samenvatting in **`_docs/CONTEXT.md` §4** meegroeien met hoe er daadwerkelijk gecodeerd
wordt in Ramon's MQL5-repo. Regels verouderen: er komt een nieuwe input-conventie bij, een
snippet wordt overal hergebruikt, een naamgevingspatroon verschuift. Dit skill vangt dat op —
maar **wijzigt nooit stilletjes**: elke regel-wijziging gaat eerst als voorstel naar Ramon.

De repo ligt op:

```
C:\Users\ramon\AppData\Roaming\MetaQuotes\Terminal\492CD01931BD0D07A159AEF5B29BF32C\MQL5\Experts\MQL5-main
```

## De kern van dit skill

**Doel:** `CODEREGELS.md` blijft de "enkele bron" en klopt met de werkelijkheid.

- `CODEREGELS.md` is **gezaghebbend** — hier komen regel-wijzigingen in.
- `CONTEXT.md` §4 is alleen een korte samenvatting — alleen bijwerken als die daadwerkelijk
  verouderd raakt. **Geen duplicatie**: geen nieuwe regels uitschrijven in CONTEXT.md.
- De regels zijn geen dictaat: een regel die nergens meer in de code wordt gevolgd én niet
  meer gewenst is, mag worden aangepast of verwijderd (weer: eerst voorstellen).

## Wanneer inschakelen

1. **Na codeer-wijzigingen** in de repo (nieuwe EA gebouwd, EA aangepast, refactor) —
   controleer of de gemaakte code nieuwe patronen vertoont.
2. **Bij vragen over de regels** ("klopt CODEREGELS nog?", "moet dit niet in de regels?").
3. **Bij twijfel** of een bestaande regel nog gevolgd wordt in de huidige code.

Gebruik het samen met `mql5-onboarding`: dat skill laadt de kern-context (CONTEXT.md,
CODEREGELS.md) en past de regels toe — dit skill houdt ze bij. Lees `CODEREGELS.md` altijd
live, niet uit het geheugen (het bestand kan gewijzigd zijn).

## De controle (na code-werk)

Loop na afloop van code-wijzigingen de volgende check:

1. **Welke patronen kwamen in de code voor?** Kijk naar: input-declaraties en -groepen,
   naamgeving (`Inp`-prefix, `_V.<MAJOR>.<MINOR>.<PATCH>`), includes, risicomanagement,
   magic-filtering, ontester-hooks, commentaar-taal, foutafhandeling, hergebruikte snippets.
2. **Staat het patroon al in `CODEREGELS.md`?** Zo ja → niets doen.
3. **Is het een consistent patroon of een eenmalige keuze?** Bewijs nodig:
   - het patroon komt **minstens 2–3 keer voor** in onafhankelijke bestanden/EA's, **of**
   - het is een expliciete keuze van Ramon (mondeling of in een verzoek), **of**
   - de oude regel wordt nergens meer gevolgd (en er is een duidelijke vervanger).
   - Eén losse keuze in één bestand is **geen regel** — dat wordt geen CODEREGELS-wijziging.
4. **Vertoont de code iets dat tegen een bestaande regel ingaat?** Kijk of dat een bewuste
   stijlverschuiving is (meerdere gevallen) of een vergissing (één geval → gewoon corrigeren,
   geen regel-wijziging).

## De regel-wijziging — altijd via een voorstel

**Nooit stilletjes schrijven.** De werkwijze:

1. **Stel voor** — presenteer aan Ramon:
   - de **regeltekst** (formulering zoals die in `CODEREGELS.md` zou komen te staan),
   - de **sectie** waar hij hoort (bijv. §2 Includes, §3 Inputs, §8 Ontester-hooks),
   - het **bewijs** (waar in de code komt het patroon voor — bestanden/voorbeelden),
   - de **reden** (waarom is dit nu een regel),
   - of **`CONTEXT.md` §4** moet meebewegen (alleen als de samenvatting verouderd raakt).
2. **Wacht op bevestiging.** Bij "nee" of twijfel: niets wijzigen. Bij een onduidelijk
   voorstel: vragen, of de veiligste optie kiezen en de keuze uitleggen.
3. **Pas toe** — schrijf alleen na akkoord:
   - `CODEREGELS.md` aanpassen (de enige plek waar regels leven),
   - `CONTEXT.md` §4 alleen bijwerken als de samenvatting niet meer klopt,
   - **changelog** bijwerken: bovenaan (of in een changelog-sectie) met datum en reden,
     zodat wijzigingen traceerbaar zijn.
4. **Meld het resultaat** — wat er veranderd is en waarom.

## Wat een regel-wijziging NIET is

- ❌ Een eenmalige keuze in één bestand (geen patroon).
- ❌ Een smaakkwestie zonder bewijs in de code.
- ❌ Een wijziging aan gedeelde bestanden (building blocks, ontester-kopieën) — die
  beïnvloeden alle EA's en vereisen altijd aparte toestemming.
- ❌ Het herschrijven van bestaande regels om ze "mooier" te maken zonder aanleiding.

## Veiligheid (actief handhaven)

- ✅ Antwoord **in het Nederlands**; alle wijzigingen in het Nederlands.
- ✅ Bestaande bestanden aanpassen en nieuwe maken — maar alleen `CODEREGELS.md` en
  eventueel `CONTEXT.md` §4 voor dit skill.
- ❌ **Geen `git commit`/`git push`** — Ramon uploadt zelf met `save.bat` / `save.sh`.
- ❌ **Gedeelde bestanden niet wijzigen zonder expliciete vraag** — building blocks
  (`MainFunctionBuildingBlocks_V.0.0.2.mqh`) en ontester-kopieën
  (`ontester_V.0.0.9.mqh` in `ExpertMACD\`, `WyckoffMeanReversion\`, `OntesterTemplate\`).
- ❌ Het done-register (`<bucket>_done.csv` in de Common-map) nooit verwijderen.
- ❌ Geen wijzigingen aan `mql5-onboarding` of andere skills — dit skill staat los.

## Verwijzingen

| Onderwerp | Bestand (relatief t.o.v. repo-root) |
|---|---|
| De codeer-regels zelf (bijwerken) | `_docs/CODEREGELS.md` |
| Kern-context + samenvatting §4 (alleen bij veroudering) | `_docs/CONTEXT.md` |
| Project-context laden (samen met dit skill) | mql5-onboarding skill (`C:\Users\ramon\.agents\skills\mql5-onboarding\SKILL.md`) |

## Compatibiliteit

- Vereist: lees- én schrijfrechten op `_docs\` in de repo.
- Werkt met elke taak in deze repo waarbij codeer-conventies veranderen. Voor puur
  niet-gerelateerde vragen is dit skill niet nodig — maar bij twijfel wél inschakelen.
