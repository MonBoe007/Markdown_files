# BollingerMeanReversion — EA

Expert Advisor die een Bollinger-rangerevertie-strategie handelt op H1: koop wanneer de prijs
onder de onderste Bollinger-band raakt en weer terugkeert in de band, verkoop bij de bovenste band.

## Status: v0.0.0 (schoon begin)

De EA bevat nu **alleen** het Bollinger-deel:

- Koppelt de standaard MT5 `iBands()`-indicator — de drie banden (boven, midden, onder).
- Leest op elke nieuwe gesloten H1-bar de banden en logt ze in de Experts-tab.
- Er zit **nog géén handelslogica** in. Die bouwen we in latere versies (v0.1.x …) stap voor stap op.

## Inputs

| Input          | Default | Betekenis                                     |
|----------------|---------|-----------------------------------------------|
| InpBandsPeriod | 20      | Periode van de Bollinger-band                 |
| InpBandsDeviation | 2.0  | Aantal standaarddeviaties van de band         |
| InpVerbose     | true    | Uitgebreide logging (Experts tab)             |

## Roadmap (gepland)

- v0.1.x — Entry-signaal detectie (slot buiten de band dat terugkeert)
- v0.2.x — Risico & geldmanagement (InpPercLots/MoneyLots/FixedLots + CheckInputs)
- v0.3.x — Nieuwsfilter-integratie (NieuwsFilter include) + SL/TP plaatsing