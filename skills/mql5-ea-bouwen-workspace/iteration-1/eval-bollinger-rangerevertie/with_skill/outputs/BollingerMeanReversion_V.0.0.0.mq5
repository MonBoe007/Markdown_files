//+------------------------------------------------------------------+
//|                                BollingerMeanReversion_V.0.0.0.mq5 |
//|                                  Copyright 2025, MetaQuotes Ltd. |
//|                                             https://www.mql5.com |
//+------------------------------------------------------------------+
//|  Versie v0.0.0 (schoon begin).                                    |
//|                                                                  |
//|  Bevat ALLEEN het Bollinger-deel:                                |
//|    - koppelt de STANDAARD MT5 iBands indicator,                  |
//|    - leest op elke nieuwe gesloten bar de drie banden en logt    |
//|      ze in de Experts-tab.                                       |
//|                                                                  |
//|  Er zit nog GEEN handelslogica in. Dat bouwen we in volgende     |
//|  versies (v0.1.x, v0.2.x ...) stap voor stap op.                 |
//+------------------------------------------------------------------+
#property copyright "Copyright 2025, MetaQuotes Ltd."
#property link      "https://www.mql5.com"
#property version   "1.00"
#property strict

//--- #include
#include <Trade\Trade.mqh>
#include "..\MainFunctionBuildingBlocks\MainFunctionBuildingBlocks_V.0.0.2.mqh"

//+------------------------------------------------------------------+
//| Inputs                                                           |
//+------------------------------------------------------------------+

//--- Bollinger
input group "=====Bollinger====="
input int   InpBandsPeriod    = 20;    // Bollinger periode
input double InpBandsDeviation = 2.0;  // Bollinger standaarddeviatie


//--- Settings EA
input group "=====Settings EA====="
input bool  InpVerbose        = true;  // Banden loggen in Experts-tab

//+------------------------------------------------------------------+
//| Globale variabelen                                              |
//+------------------------------------------------------------------+

// Handle
int      HandleBands;

// Buffers
double   UpBuffer[];
double   MidBuffer[];
double   DnBuffer[];

//+------------------------------------------------------------------+
//| Expert initialization function                                  |
//+------------------------------------------------------------------+
int OnInit()
{
   // Koppel de STANDAARD (ingebouwde) MT5 Bollinger Bands indicator
   HandleBands = iBands(Symbol(), PERIOD_CURRENT, InpBandsPeriod, 0,
                        InpBandsDeviation, PRICE_CLOSE);
   if(HandleBands == INVALID_HANDLE)
   {
      Print("Kon de Bollinger Bands indicator niet koppelen, foutcode: ",
            GetLastError());
      return(INIT_FAILED);
   }

   // Forceer timeseries-richting: index 0 = huidige bar
   ArraySetAsSeries(UpBuffer,   true);
   ArraySetAsSeries(MidBuffer,  true);
   ArraySetAsSeries(DnBuffer,   true);

   return(INIT_SUCCEEDED);
}

//+------------------------------------------------------------------+
//| Expert deinitialization function                                 |
//+------------------------------------------------------------------+
void OnDeinit(const int reason)
{
   if(HandleBands != INVALID_HANDLE)
      IndicatorRelease(HandleBands);
}

//+------------------------------------------------------------------+
//| Expert tick function                                             |
//+------------------------------------------------------------------+
void OnTick()
{
   // Alleen reageren op een nieuwe (gesloten) bar
   if(!IsNewBar())
      return;

   UpdateBands();
}

//+------------------------------------------------------------------+
//| Selfmade functions                                               |
//+------------------------------------------------------------------+

// Lees de banden van de zojuist bevestigde bar en log ze.
void UpdateBands()
{
   int copied = CopyBuffer(HandleBands, 0, 1, 1, UpBuffer);  // boven
   CopyBuffer(HandleBands, 1, 1, 1, MidBuffer);              // midden
   CopyBuffer(HandleBands, 2, 1, 1, DnBuffer);               // onder

   if(copied <= 0)
      return;

   if(InpVerbose)
      Print("Band boven " , DoubleToString(UpBuffer[0],  _Digits),
            " | midden ",    DoubleToString(MidBuffer[0], _Digits),
            " | onder  ",    DoubleToString(DnBuffer[0],  _Digits));
}
//+------------------------------------------------------------------+