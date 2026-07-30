/* cap input rows for the captured run */
options obs=100;

/* The upstream script reads input.storm_summary from the SAS training data
   library (S:/workshop/EPG1V2/data), not part of this repo. We point input at
   WORK and stand up a small mock storm_summary carrying the columns the script
   drops/keeps (Type, Hem_EW, Hem_NS, MinPressure, Lat, Lon plus Name, Basin,
   Season, MaxWindMPH). Basin codes are chosen so the SUBSTR(Basin,2,1)="P"
   filter (Pacific-basin storms: EP/NP/SP/WP) keeps a clear subset. */
libname input (work);

data input.storm_summary;
    length Name $ 12 Basin $ 2 Type $ 2 Hem_EW $ 1 Hem_NS $ 1;
    input Name $ Basin $ Season Type $ MinPressure MaxWindMPH Hem_EW $ Hem_NS $ Lat Lon;
    datalines;
Alberto NA 2006 TS 993 70 W N 24.0 78.5
Daniel EP 2006 HU 933 150 W N 12.4 110.1
Ioke WP 2006 HU 920 160 E N 15.0 170.5
Fabio EP 2006 TS 1002 45 W N 14.2 108.0
Xangsane WP 2006 HU 940 130 E N 16.1 125.3
Helene NA 2006 HU 954 120 W N 28.0 45.0
Gordon NA 2006 HU 955 105 W N 34.0 40.0
Zeta SP 2006 TS 998 60 E S 18.0 160.0
;
run;
