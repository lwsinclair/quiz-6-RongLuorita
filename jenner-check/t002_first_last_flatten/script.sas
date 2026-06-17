/* Quiz 6 - alternative flatten using first./last. and RETAIN (Rong Luo).
   This is the author's second approach to the same questions, building a
   one-row-per-patient flat file with a single DATA step pass over the
   sorted encounters.  The external course library reads are replaced by
   the sample WORK.encounter built in autoexec.sas; the BY-group logic is
   unchanged. */

*dataset of encounters in 2003;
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

*Flat file by per patient ID;
ods listing;

data encflat;
set encounter_s;
by encPatWID;
retain emerg inpt counte counti count;
if first.encPatWID then do;
counte=0;
counti=0;
countotal=0;
emerg=0;
inpt=0;
end;
if EncVisitTypeCd="EMERG" then do;
emerg=1;
counte=counte+1;*set flag for emerg;
end;
if EncVisitTypeCd="INPT" then do;
inpt=1;
counti=counti+1;*set flag for inpt;
end;
countotal=counte+counti;
if last.encPatWID then do;
keep encwid encPatWID emerg inpt counte counti countotal;
output;
end;
run;

proc freq data=encflat;
tables inpt emerg counte counti countotal;
run;
