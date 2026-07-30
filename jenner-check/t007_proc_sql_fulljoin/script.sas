data dataset1;
    set input.lb;
run;

data dataset2;
    set input.lab_metropolis;
run;

proc sql;
 create table unmatchingtest as
 select a.SUBJID,
        b.SUBJECT_ID,
        a.LBCAT,
		b.LBCAT as LBCAT2,
        a.LBTEST,
		b.LBTEST as LBTEST2,
        a.VISIT,
		b.VISIT as VISIT2,
		case
          when a.LBTEST = b.LBTEST then "Matching Test"
		  else "Not Matching Test"
		end as Identifier_Column
from dataset1 as a
Full Join dataset2 as b
on a.SUBJID = b.SUBJECT_ID and a.VISIT = b.VISIT and a.LBCAT = b.LBCAT;
quit;

proc sql;
  create table mismatch_count as 
  select SUBJID, count(case when Identifier_Column = "Not Matching Test" then 1 else 0 end) as Mismatch_count
  from unmatchingtest
  group by SUBJID, VISIT, LBCAT;
quit;
