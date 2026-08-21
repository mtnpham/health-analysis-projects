options obs=100; /* cap input rows for the captured run */

/* Mock stand-in for hca202.frmgham (Framingham Heart Study longitudinal
   exam data), since the original private course libname is unavailable
   here. Columns match what FraminghamStudy_Analysis.sas reads: sex,
   period (exam number), time (days since baseline), randid (subject id),
   totchol, diabetes, bmi, age, hdlc, ldlc. Three exam periods per subject
   so the by-randid first./last. retain logic in the script (TIMECHOL,
   TIMEDIAB, EXPOSURE, NEWEVNT) has real longitudinal structure to work
   with. */
data hca202.frmgham;
  input randid period time sex age bmi totchol hdlc ldlc diabetes;
  datalines;
1001 1 0    1 45 24.1 210 48 130 0
1001 2 2190 1 51 24.8 235 45 150 0
1001 3 4380 1 57 25.6 260 40 170 1
1002 1 0    2 39 22.3 190 58 100 0
1002 2 2190 2 45 22.9 205 55 110 0
1002 3 4380 2 51 23.5 215 52 118 0
1003 1 0    1 60 29.4 250 38 175 0
1003 2 2190 1 66 30.1 268 35 190 1
1003 3 4380 1 72 30.9 275 33 200 1
1004 1 0    2 33 20.8 175 62 90  0
1004 2 2190 2 39 21.2 182 60 95  0
1004 3 4380 2 45 21.9 188 59 98  0
1005 1 0    1 50 27.7 245 42 160 0
1005 2 2190 1 56 28.3 255 41 165 0
1005 3 4380 1 62 29.0 262 39 172 0
1006 1 0    2 28 19.6 160 65 80  0
1006 2 2190 2 34 20.0 168 63 85  0
1006 3 4380 2 40 20.5 172 61 88  0
1007 1 0    1 55 26.5 238 46 140 0
1007 2 2190 1 61 27.1 244 44 148 0
1007 3 4380 1 67 27.8 251 43 155 1
1008 1 0    2 42 23.9 200 56 105 0
1008 2 2190 2 48 24.4 208 54 112 0
1008 3 4380 2 54 25.0 214 53 118 0
;
run;
