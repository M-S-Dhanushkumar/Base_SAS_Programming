/* cap input rows for the captured run */
options obs=100;

/* The upstream script reads input.lb and input.lab_metropolis from a local
   Windows path (C:\Users\...\Test_SAS_Datasets), not part of this repo. We
   point input at WORK and stand up two small mock lab (LB-domain) tables with
   the columns the PROC SQL join uses: lb has SUBJID/LBCAT/LBTEST/VISIT,
   lab_metropolis has SUBJECT_ID/LBCAT/LBTEST/VISIT. Values are chosen so the
   FULL JOIN yields both matching and non-matching test rows. */
libname input (work);

data input.lb;
    length SUBJID $ 6 LBCAT $ 12 LBTEST $ 20 VISIT $ 10;
    input SUBJID $ LBCAT $ LBTEST $ VISIT $;
    datalines;
S001 HEMATOLOGY Hemoglobin BASELINE
S001 CHEMISTRY Glucose BASELINE
S002 HEMATOLOGY Hematocrit WEEK4
S002 CHEMISTRY Sodium WEEK4
S003 HEMATOLOGY Platelets BASELINE
;
run;

data input.lab_metropolis;
    length SUBJECT_ID $ 6 LBCAT $ 12 LBTEST $ 20 VISIT $ 10;
    input SUBJECT_ID $ LBCAT $ LBTEST $ VISIT $;
    datalines;
S001 HEMATOLOGY Hemoglobin BASELINE
S001 CHEMISTRY Creatinine BASELINE
S002 HEMATOLOGY Hematocrit WEEK4
S002 CHEMISTRY Potassium WEEK4
S004 HEMATOLOGY WBC BASELINE
;
run;
