# InballanceBreakout — aanvulling: Trailing Stop

*(Fragment dat in de bestaande README van InballanceBreakout komt, naast de huidige tekst.)*

## Trailing Stop (toegevoegd in _V.x.1.y)

Een optionele trailing stop die de stop-loss van open posities naar de winstrichting meeverplaatst.
Nieuw gedrag houdt oud gedrag: staat hij uit, dan doet de EA precies wat hij deed.

## Nieuwe inputs

| Input            | Default | Betekenis                                           |
|------------------|---------|-----------------------------------------------------|
| InpTrailingType  | Uit     | Uit / vaste punten / ATR-factor / percentage        |
| InpTrailingLevel | 100     | Afstand (punten/ATR-factor), afhankelijk van type   |
| InpTrailingMinProfit | 0    | Start pas trailen vanaf deze minimale winst (punten)|

## Verplaatsingsregel

- Alleen naar winstrichting verplaatsen (nooit SL verslechteren).
- Altijd via `NormalizePrice()`, en respecteer `SYMBOL_TRADE_STOPS_LEVEL`.