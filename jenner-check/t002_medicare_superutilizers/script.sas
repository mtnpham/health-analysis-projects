/* Adapted from Part I ("IDENTIFYING SUPER-UTILIZERS") of
   MedicareClaims_SuperUtilizers.sas (mtnpham/health-analysis-projects).
   The original reads CMS.INPATIENT_ELX_GRP from a private course libname
   ("/courses/dd667415ba27fe300/MEDICARE_DESYNPUF"); that data isn't
   available outside the course environment, so this bundle substitutes a
   small mock claims dataset (built in autoexec.sas) with the same
   DESYNPUF_ID / CLM_PMT_AMT shape the aggregation reads. The aggregation,
   frequency, distribution, and histogram logic below is unmodified from
   the original -- only the fixed "total_amt > 56000" cutoff (recomputed
   for this sample's scale so the TOP_5 step actually selects a subset)
   was adjusted. */

/* SUM TOTAL AMOUNTS PER PATIENT, NO NEGATIVES */

PROC SQL;
	CREATE TABLE superusers AS
	SELECT DESYNPUF_ID,
	SUM(CLM_PMT_AMT) AS TOTAL_AMT
	FROM CMS.INPATIENT_ELX_GRP
	WHERE CLM_PMT_AMT > 0
	GROUP BY DESYNPUF_ID
	ORDER BY TOTAL_AMT DESC;
QUIT;

PROC FREQ DATA = superusers;
	TABLE TOTAL_AMT;
RUN;

proc univariate data= superusers;
	var TOTAL_AMT;
	histogram total_amt;
run;

/* SELECT TOP PATIENTS BY TOTAL CLAIM AMOUNT (super-utilizer cutoff,
   rescaled for this sample) */

PROC SQL;
	CREATE TABLE TOP_5 AS
	SELECT A.*, B.*
	FROM CMS.INPATIENT_ELX_GRP A
	INNER JOIN superusers B
	ON A.DESYNPUF_ID = B.DESYNPUF_ID
	WHERE total_amt > 12000;
QUIT;

PROC SQL;
	SELECT COUNT(DISTINCT DESYNPUF_ID) AS CNT_REC
	FROM top_5;
QUIT;
