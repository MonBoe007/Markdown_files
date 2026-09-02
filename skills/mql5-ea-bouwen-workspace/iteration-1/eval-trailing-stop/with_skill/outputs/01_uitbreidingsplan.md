# Uitbreidingsplan — trailing stop op InballanceBreakout

Stap volgens de skill: bij een bestaande EA eerst het plan schetsen vóór code.

## Waar de trailing past

InballanceBreakout opent posities (long/short) op een imbalance-break. Een trailing stop komt
bovenaan elke positie "volgen" als de prijs in winst loopt. Dat is een **nieuw, los onderdeel**:
het raakt de entry-logica niet, dus bouwen we het als MINOR (`_V.x.1.y`, deelt de bucket).

## Hoe het werkt (algemeen plaatje)

Per bestaande positie (gefilterd op magic + symbool):
1. Bepaal paraatgericht tegenover de positie (long → prijs−trailing, short → prijs+trailing).
2. Bereken de nieuwe SL altijd via `NormalizePrice()` (tick-size).
3. Verplaats de SL **alleen dieper in winst** (verhoog long-SL / verlaag short-SL) — nooit terug.

## Nieuwe inputs (input-groep)

- `=====Trailing Stop=====` met:
  - `InpTrailingLevel` (double, in geld/punten of ATR — voorstel: vast punten)
  - `InpTrailingType` (enum: uit / vaste punten / ATR-factor / percentage)
  - `InpTrailingMinProfit` (pas starten als er minimaal zoveel winst is)

## Dataflow

- Op elke tisk (niet alleen nieuwe bar) voor snelle trailing; wél rekening houden met
  broker-minimale stopafstand (`SYMBOL_TRADE_STOPS_LEVEL`).

## Verder

- De README van InballanceBreakout krijgt een korte "Trailing stop"-paragraaf met de nieuwe
  inputs-tabel.
- Dit wordt één hap (één nieuwe version `_V.x.1.y`) — geen mini-refactor tussendoor.