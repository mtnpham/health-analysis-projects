options obs=100; /* cap input rows for the captured run */

/* Mock stand-in for CMS.INPATIENT_ELX_GRP (CMS DE-SynPUF inpatient claims
   joined to the Elixhauser comorbidity grouper), since the original
   private course libname is unavailable here. Only the two columns Part I
   of the script reads are needed: DESYNPUF_ID (patient id) and
   CLM_PMT_AMT (claim payment amount, some negative as in real claims
   data e.g. adjustments/reversals). Several claims per patient so the
   SUM/GROUP BY aggregation has real work to do. */
data CMS.INPATIENT_ELX_GRP;
  input DESYNPUF_ID $ CLM_PMT_AMT;
  datalines;
P001 4200
P001 3100
P001 5000
P002 1800
P002 2200
P003 15000
P003 -500
P003 6000
P004 900
P004 1100
P005 8000
P005 7500
P006 500
P006 300
P006 200
P007 20000
P007 -1000
P008 2500
P008 2500
P008 2500
;
run;
