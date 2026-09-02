# Architectuur-schets — BollingerMeanReversion

Stap volgens de skill: eerst het plaatje schetsen voordat er ook maar één regel code staat.
(Rules gelabeld uit CONTEXT.md/CODEREGELS.md.)

**Vraag die ik eerst stel:** de opdracht zegt "Bollinger-rangerevertie op H1 met nieuwsfilter".
Ik neem als veiligste aanname aan: koop bij een uitbraak naar beneden (prijs raakt onderste
Bollinger-band) die weer terugkeert in de band (gemiddelde reverteit), en verkoop bij de
bovenste band. Munt/stel: EURUSD. Zeg het als dit niet klopt.

## Modules / functies

| Bouwsteen | Waar voor bedoeld |
|---|---|
| `iBands()`-handle | levert de 3 banden (boven, midden/basis, onder) |
| `IsNewBar()` (bouwblok) | alleen op nieuwe gesloten H1-bar reageren |
| `CountOpenPositions()` (bouwblok) | flter op magic-nummer (posities én pending) |
| `CalcLot()` / `NormalizePrice()` (bouwblok) | lotgrootte uit risicomethode, prijs op tick-size |
| Eigen `CheckSignal()` / `UpdateBands()` | lees banden, bepaal entry-zijde |

## Dataflow

- Indicator: standaard MT5 `iBands` op `PERIOD_CURRENT` (H1).
- Reactie: op **nieuwe gesloten bar** (via `IsNewBar`) — geen repaint, géén herhaalde entries.
- Signaal: koop als slot onder de onderste band én terugkeert in de band; verkoop spiegelbeeld.

## Voorziene inputs (input-groepen, `Inp`-prefix)

- `=====Bollinger=====`: `InpBandsPeriod`, `InpBandsDeviation`.
- `=====Settings EA=====`: `InpVerbose`.
- Later versie v0.2.x: risicogroep `=====Risico=====` (`InpPercLots`/`InpMoneyLots`/`InpFixedLots`).

## Nieuwsfilter (extra eis)

Vraagt het `NieuwsFilter`-include (downloader + include) — laat ik als roadmap-punt v0.3.x staan
en bedenk ik pas als de handelslogica staat. Zo blijft elke stap klein.

## Ontester

Nieuwe strategie → backtest-EA. In de echte map zou ik starten vanuit `OntesterTemplate/`
(ontester-hooks + lokale `ontester_V.0.0.9.mqh`). In deze test-output toon ik alleen de skeleton.