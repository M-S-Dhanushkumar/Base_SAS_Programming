/* cap input rows for the captured run */
options obs=100;

/* The upstream script reads pg1.storm_summary from the SAS training data
   library (S:/workshop/EPG1V2/data), which is not part of this repo. We
   point the pg1 libref at WORK and stand up a small mock storm_summary
   with the same columns/types the script uses (Name, Basin, MinPressure,
   StartDate) so the DATA step and PROC FREQ run exactly as written. */
libname pg1 (work);

data pg1.storm_summary;
    length Name $ 12 Basin $ 2;
    format StartDate date9.;
    input Name $ Basin $ MinPressure StartDate :date9.;
    datalines;
Alberto NA 993 03Jun2006
Beryl NA 1000 18Jul2006
Chris NA 1001 01Aug2006
Debby NA 999 21Aug2006
Ernesto NA 985 24Aug2006
Florence NA 972 03Sep2006
Gordon NA 955 10Sep2006
Helene NA 954 12Sep2006
Isaac NA 985 27Sep2006
Bud EP 1000 11Jun2006
Carlotta EP 981 12Jul2006
Daniel EP 933 16Jul2006
Wilma NA 882 19Oct2005
Rita NA 895 18Sep2005
Emilia EP 989 21Jul2006
Fabio EP 1002 01Aug2006
Gilma EP 1004 01Aug2006
Hector EP 966 15Aug2006
Ileana EP 955 21Aug2006
John EP 948 28Aug2006
Zeta NA . 30Dec2005
;
run;
