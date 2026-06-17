/* Quiz 6 - PROC MEANS flatten approach (Rong Luo).
   Adapted for self-contained running: the external course library reads
   (libname epi / libname ex) are replaced by the sample WORK.encounter
   dataset built in autoexec.sas.  All analysis logic is unchanged. */

proc contents data=encounter varnum;
run;

data encounter2013;
set encounter;
where year(datepart(encStartDtm))=2003;
run;

*examine no duplicate encounters;
proc sort data=encounter2013 nodupkey;
by EncWID;
run;

*sort by patient ID;
proc sort data=encounter2013 out=encounter_s;
by encPatWID;
run;


*Q1: at least 1 inpatient encounter in 2003;
data encounteri;
set encounter_s;
inpt=0;*create a new variable for inpatient encounters;
if EncVisitTypeCd="INPT" then inpt=1;*flag for inpt if patient has inpatient encounter;
run;

proc means data=encounteri noprint;
class encPatWID;
types encPatWID;
output out=inptflat n(inpt)=count sum(inpt)=inpt_count max(inpt)=inpt;
run;

proc freq data=inptflat;
tables inpt count inpt_count;
run;


*Q2: at least 1 emergency room encounter in 2003;
data encountere;
set encounter_s;
emerg=0;*create a new variable for emergency room encounters;
if EncVisitTypeCd="EMERG" then emerg=1;*flag for emerge if patient has 1 emergency encounter;
run;

proc means data=encountere noprint;
class encPatWID;
types encPatWID;
output out=emergflat n(emerg)=count sum(emerg)=emerg_count max(emerg)=emerg;
run;

proc freq data=emergflat;
tables emerg count emerg_count;
run;


*Q4: total number of encounters (of either type) per patient;
ods listing;

data final;
merge inptflat(in=a) emergflat(in=b);
by encPatWID;
if a and b;
totalencounter=inpt_count+emerg_count;*total number encounters (of either type) per patient;
run;

proc freq data=final;
tables totalencounter inpt_count emerg_count;
run;
