---
name: update-skills
description: "Update en verbeter bestaande skills in Ramon's agent-setup, zoals mql5-ea-bouwen, mql5-onboarding, mql5-coderegels, opencode-skills of eigen skills. Gebruik dit skill zodra de gebruiker wil dat een skill wordt aangepast, verbeterd, gerepareerd, korter gemaakt, in lijn gebracht met de repo-documentatie, of een stap achterloopt op de werkelijkheid — ook bij vage uitspraken als 'deze skill klopt niet meer' of 'maak hem sneller'. Het doet vóór elke wijziging een snapshot, behoudt de skill-naam, houdt skills in sync met _docs/CONTEXT.md en CODEREGELS.md, en valideert het resultaat met quick_validate.py. Voor het maken van een gloednieuwe skill of het meten van prestaties met evals, gebruik je het skill-creator skill."
---

# Update Skills — snel en veilig een bestaande skill verbeteren

Ramon beheert een hele set agent-skills naast zijn repo. Een skill verbeteren is
gevoelig: de **naam is de identiteit** (andere skills en tools ernaar verwijzen), de
**description bepaalt wanneer de skill triggert**, en de **body moet kloppen met de
werkelijkheid en de repo-documentatie**. Ad-hoc aanpassen drijft skills uit elkaar.
Dit skill codificeert de snelle, veilige update-kringloop zodat elke wijziging *gericht,
reversibel en gevalideerd* is.

De kern: **snapshot vóór, gericht bewerken, validatie ná, en vóór/na melden.** Geen stille
wijzigingen, geen hernoemen, geen scope-creep naar andere skills.

## Wanneer dit skill gebruiken

- De gebruiker zegt dat een skill moet worden **aangepast, verbeterd, gerepareerd,**
  **korter** of **nauwkeuriger**.
- Een skill is **verouderd** omdat de repo-regels (`_docs/CONTEXT.md`,
  `_docs/CODEREGELS.md`) zijn veranderd en de skill die info nog spiegelt.
- De gebruiker merkt op dat een skill **niet triggert** of de **beschrijving pover** is.
- De gebruiker vraagt om een skill in lijn te brengen met hoe er daadwerkelijk gewerkt wordt.

Gebruik dit skill **niet** voor: het bouwen van een *gloednieuwe* skill (dat is
`skill-creator`), of het hard meten van prestatie (evals/benchmarks — Nederland eerst
`skill-creator`). Dit skill is de snelle, menselijke standaard.

## Waar skills leven

Lees altijd live; de set groeit. Zoek in deze locaties als het pad niet gegeven is:

- `C:\Users\ramon\.agents\skills\<naam>\SKILL.md` — persoonlijke skills
  (bijv. `mql5-ea-bouwen`, `mql5-onboarding`, `mql5-coderegels`, `skill-creator`, ...).
- `C:\Users\ramon\.config\opencode\skills\<naam>\SKILL.md` — opencode-skills
  (bijv. `mt5-backtest`, `log`, `setup`, `week-review`).

De repo zelf (met `_docs\CONTEXT.md` en `_docs\CODEREGELS.md`) staat op:

```
C:\Users\ramon\AppData\Roaming\MetaQuotes\Terminal\492CD01931BD0D07A159AEF5B29BF32C\MQL5\Experts\MQL5-main
```

## De update-kringloop (kern)

### Stap 1 — Identificeer de skill
Als de gebruiker geen pad geeft, zoek in beide locaties; kies de juiste op naam. Bevestig
bij twijfel welk pad bedoeld is — niet raden tussen een persoonlijke en een opencode-skill
met bijna dezelfde naam.

### Stap 2 — Lees de skill én de bron-documenten live
Lees de hele `SKILL.md`. Voor een MQL5-skill lees ook `_docs/CONTEXT.md` en
`_docs/CODEREGELS.md` (deze kunnen gewijzigd zijn — nooit uit het geheugen). Voor
opencode-skills zoals `mt5-backtest` is de belangrijkste "bron" de werkelijke tooling
(paden/templates naast de skill), niet de repo-doc.

**Bron-van-waarheid:** `CONTEXT.md`/`CODEREGELS.md` *zijn* de enkele bron voor de
MQL5-regels. Een skill mag ernaar **verwijzen** (progressive disclosure), maar dupliceert
geen muren tekst. Als de skill een regel anders stelt dan CONTEXT/CODEREGELS, is de skill
verouderd en wint de repo-doc — breng de skill in lijn.

### Stap 3 — Snapshot vóór elke wijziging
Altijd een reversibele kopie maken vóór je iets aanpast:

```bash
mkdir -p "C:\Users\ramon\.agents\skills\_backups"
cp -r "C:\Users\ramon\.agents\skills\<naam>" \
      "C:\Users\ramon\.agents\skills\_backups\<naam>-bak-<jjjjmmdd>"
```

Zo kan elke wijziging ongedaan worden gemaakt. Zeg kort dat de snapshot bestaat.

### Stap 4 — Bewerk gericht en minimaal
- **Behoud de `name`** (directorynaam én `name`-frontmatter) volledig ongewijzigd.
  Nooit hernoemen naar `...-v2`.
- Pas de **`description`** alleen aan als de trigger moet verbeteren: benoem zowel *wat*
  de skill doet als *wanneer* te gebruiken, en verwijs naar verwante skills zodat ze elkaar
  niet bevechten. Zet de "wanneer"-info in de description, niet in de body.
- Houd de **body onder ±500 regels**; verplaats detail dat je toevoegt naar een
  `references/<onderwerp>.md`-bestand en verwijs er met een lees-moment naar.
- Maak **alleen de gevraagde verbetering.** Weersta de neiging om tegelijk andere
  verbeteringen "even mee te nemen" — één gerichte wijziging is makkelijker te beoordelen.

### Stap 5 — Houd synchroon met de repo-regels (voor MQL5-skills)
Breng de skill in lijn met de huidige `CONTEXT.md`/`CODEREGELS.md`. Basischecklist:

- Bestandsnaam `<Naam>_V.<MAJOR>.<MINOR>.<PATCH>.mq5` (punt ná de V).
- `#property version "1.00"`; includes: `<Trade/Trade.mqh>` altijd als eerste, daarna alleen
  de losse blocks uit `Blocks\` die de EA gebruikt; het ontester-integration-block
  (`Blocks\Ontester_V.0.0.9.mqh`) ná de inputs met `#define EA_InputValues` ervoor
  (CODEREGELS §3/§6).
- Inputs met `input group "=====Naam====="` en `Inp`-prefix.
- Risicomanagement `InpPercLots`/`InpMoneyLots`/`InpFixedLots`: **exact 1 > 0**,
  `CheckInputs()` in `OnInit` → `INIT_FAILED`.
- Magic-filter op posities én pending orders.
- Ontester: `EA_InputValues` + `Ontester_CurrentCombo()` exact synchroon met de
  input-declaraties; **nooit zelf `OnTester*` definiëren** (de ontester-include levert die);
  backtest-EA's includeren het ontester-integration-block uit `Blocks\` (CODEREGELS §6);
  done-register nooit verwijderen.
- Versiebeleid: MAJOR = aparte bucket, MINOR/PATCH delen de bucket.
- Commentaar en uitleg in het Nederlands.

Als een skill hier tegenaan schuurt, verwijs naar de betreffende sectie van
`CODEREGELS.md` in plaats van de volledige regels te kopiëren.

### Stap 6 — Valideer met quick_validate.py
```bash
PYTHONUTF8=1 python "C:\Users\ramon\.agents\skills\skill-creator\scripts\quick_validate.py" "C:\Users\ramon\.agents\skills\<naam>"
```
De `PYTHONUTF8=1` is nodig: het script leest met de systeem-encoding en Nederlandse
accenten (é, ó) breken anders de decode. Het controleert frontmatter (kebab-case-naam,
verplichte description zonder `< >`, max lengtes) en geeft "Skill is valid!". Los op wat	het meldt; meld het eindresultaat als **"Skill is valid!"**.

### Stap 7 — Meld vóór/na
Vat samen wat er veranderd is en **waarom** die keuzes zinvol zijn (niet alleen wát).
Maak het de gebruiker makkelijk te beoordelen: kort lijstje "vóór → ná", plus de snapshot-locatie.

## Veiligheid (actief handhaven)

- ✅ Antwoord en alle skills-tekst in het **Nederlands**.
- ✅ **Snapshot vóór** elke wijziging; elke wijziging is daardoor ongedaan te maken.
- ✅ Behoud de skill-naam; maak nooit stilletjes een `-v2`-variant.
- ✅ Bestaande skills bewerken; nieuwe skills maak je alleen op verzoek (anders `skill-creator`).
- ✅ Andere skills **nooit** aanpassen als bijvangst van één edit — blijf bij de gevraagde skill.
- ❌ **Geen `git commit`/`git push`** in de repo (Ramon uploadt met `save.bat`/`save.sh`).
- ❌ **Geen gedeelde MQL5-bestanden** wijzigen (building blocks in `Blocks\`, ontester-bron
  en -kopieën) — dat is apart werk met aparte toestemming.
- ❌ Geen skills uit de `_backups\`-map verwijderen zonder expliciete vraag.
- ❌ Het done-register (`<bucket>_done.csv` in de Common-map) nooit verwijderen.

## Optioneel — als de gebruiker wil meten

Dit skill is de snelle weg. Wil Ramon een wijziging óók bewijzen met evals (with-skill vs
baseline, benchmark-viewer), wijs dan door naar `skill-creator` en gebruik de snapshot uit
Stap 3 als baseline. Run de evals pas als de inhoudelijke revisie rond is.

## Verwijzingen

| Onderwerp | Pad |
|---|---|
| Persoonlijke skills | `C:\Users\ramon\.agents\skills\` |
| Opencode-skills | `C:\Users\ramon\.config\opencode\skills\` |
| Snelle validatie-script | `C:\Users\ramon\.agents\skills\skill-creator\scripts\quick_validate.py` |
| Skills maken/met knop evals | `C:\Users\ramon\.agents\skills\skill-creator\SKILL.md` |
| Kern-context (MQL5-repo) | `...\MQL5-main\_docs\CONTEXT.md` |
| Codeer-regels (MQL5-repo) | `...\MQL5-main\_docs\CODEREGELS.md` |

> **Compatibiliteit:** heeft lees- én schrijfrechten nodig op `~/.agents/skills\` en
> `~/.config\opencode\skills\`, plus Python 3 voor quick_validate.py. Werkt voor elke
> skill in Ramon's setup; voor puur niet-gerelateerde vragen niet nodig — maar bij twijfel
> wél dit skill inschakelen.