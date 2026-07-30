/* cap input rows for the captured run */
options obs=100;

/* The upstream script reads input.storm_summary and input.storm_range from
   the SAS training data library (S:/workshop/EPG1V2/data), not part of this
   repo. We point the input libref at WORK and stand up small mock tables with
   the columns/types the script uses (StartDate, EndDate, Hem_EW, Hem_NS, Lat,
   Lon on storm_summary; Wind1-Wind4 on storm_range) so the DATA steps run as
   written. */
libname input (work);

data input.storm_summary;
    length Name $ 12 Basin $ 2 Hem_EW $ 1 Hem_NS $ 1;
    format StartDate EndDate date9.;
    input Name $ Basin $ StartDate :date9. EndDate :date9. Hem_EW $ Hem_NS $ Lat Lon;
    datalines;
Agatha EP 30May1980 03Jun1980 W N 12.4 95.1
Bonnie NA 04Aug1980 11Aug1980 W N 24.0 78.5
Charley NA 20Aug1980 24Aug1980 W N 27.3 82.1
Allen NA 31Jul1980 11Aug1980 W N 18.2 90.4
Georges NA 15Sep1998 01Oct1998 W N 21.5 85.0
;
run;

data input.storm_range;
    length Name $ 12;
    input Name $ Wind1 Wind2 Wind3 Wind4;
    datalines;
Agatha 35 45 55 40
Bonnie 60 75 85 70
Charley 90 110 130 105
Allen 120 145 165 150
Georges 80 95 105 90
;
run;
