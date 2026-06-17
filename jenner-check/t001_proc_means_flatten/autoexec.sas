options obs=100;
options formchar="|----|+|---+=|-/\<>*";

/* ------------------------------------------------------------------ *
 * Sample encounter data standing in for the course library dataset   *
 * epi.nencounter (a local SAS library on the original author's PC).  *
 * Columns match what the quiz script reads: EncWID (encounter id),   *
 * encPatWID (patient id), encStartDtm (a SAS datetime), and          *
 * EncVisitTypeCd (visit type: INPT / EMERG / OUTP).  All datetimes   *
 * fall in calendar year 2003 so the year() filter keeps every row.   *
 * ------------------------------------------------------------------ */
data encounter;
  length EncVisitTypeCd $8;
  input EncWID encPatWID encStartDtm datetime19. EncVisitTypeCd $;
  format encStartDtm datetime19.;
  datalines;
1001 1 01JAN2003:08:15:00 INPT
1002 1 14FEB2003:10:00:00 EMERG
1003 2 03MAR2003:22:30:00 EMERG
1004 2 19MAR2003:09:45:00 OUTP
1005 3 07APR2003:14:20:00 INPT
1006 3 11MAY2003:16:05:00 INPT
1007 4 21JUN2003:23:10:00 EMERG
1008 5 30JUL2003:07:00:00 OUTP
1009 6 02AUG2003:12:40:00 INPT
1010 6 09AUG2003:18:55:00 EMERG
1011 7 15SEP2003:11:25:00 EMERG
1012 7 27OCT2003:13:35:00 EMERG
1013 8 04NOV2003:06:50:00 INPT
1014 9 12DEC2003:19:05:00 OUTP
1015 10 25DEC2003:21:15:00 EMERG
;
run;
