/* cap input rows for the captured run */
options obs=100;

/* The upstream script reads pg1.np_summary from the SAS training data
   library (S:/workshop/EPG1V2/data), not part of this repo. We point pg1 at
   WORK and stand up a small mock np_summary whose Type column covers the
   branches the multi-way IF/ELSE-IF tests (NM, NP, PRESERVE, RIVERWAYS, NS
   plus an unmatched type) so PROC FREQ reports every ParkType bucket. */
libname pg1 (work);

data pg1.np_summary;
    length Reg $ 2 Type $ 10 ParkName $ 40;
    input Reg $ Type $ ParkName $40.;
    datalines;
IM NP Yellowstone National Park
IM NP Grand Canyon National Park
SE NM Fort Sumter National Monument
PW NM Muir Woods National Monument
AK NPRE Bering Land Bridge Preserve
MW RVR Ozark National Scenic Riverways
NE NS Cape Cod National Seashore
SE NS Cape Hatteras National Seashore
PW RIVERWAYS Niobrara Scenic River
IM NHS Homestead National Site
;
run;
