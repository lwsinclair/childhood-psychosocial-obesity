/* Adapted from CODE/figures-tables.sas (MHDS-NYSPI-CU/childhood-psychosocial-obesity) */
/* Author's figure/table derivation DATA step (obese, severeobese, childabuse,         */
/* parentdeath, parentdivorce, earlykid1, composite stressors) followed by the Table 1 */
/* complex-survey crosstab via PROC SURVEYFREQ, run against the synthetic stand-in.     */

data mydata;
set mydata_bmi0821;

if n1q8f =1 or n1q8h =1 then parentdeath=1;
else if n1q8f =2 or n1q8h =2 then parentdeath=2;

if n1q8a = 9 then parentdivorce =.;
else if (n1q8a = 1) or (n1q8a =2) then parentdivorce = n1q8a;
else if n1q8a = . then parentdivorce =3;

if chvb = 1 or chpa =1 or chsa =1 then childabuse=1;
else if chvb = 2 and chpa =2 and chsa =2 then childabuse=2;

if N1Q11A = 99 then earlykid1 = .;  /*with early kid (<=17)*/
 else if N1Q11A = 0 then earlykid1 = 0;
 else if N1Q11B = 99 then earlykid1 = .;
 else if N1Q11B >17 then earlykid1 = 0;
 else earlykid1 =1;

if bmi2 =1 or bmi2=2 then obese=0;
else obese =1;

if bmi2 = 5 then severeobese=1;
else severeobese=0;

/*combine mdd18 anxiety18 or ptsd18 as one new variable*/
if mdd18 =1 or anxiety18 = 1 or ptsd18 = 1 then mdd_anxiety_ptsd18 =1;
else if mdd18 =0 and anxiety18 = 0 and ptsd18 = 0 then mdd_anxiety_ptsd18 =0;

/*combine alcohol18 nicotine18 or drug18 as one new variable*/
if alcohol18 = 1 or nicotine18 = 1 or drug18 =1 then aud_dud_tud18 =1;
else if alcohol18 = 0 and nicotine18 = 0 and drug18 =0 then aud_dud_tud18 =0;

stress_abuse = 2- childabuse;
stress_parentdeath = 2 - parentdeath;
if parentdivorce =1 or parentdivorce = 3 then stress_parentdivorce =1;
else if parentdivorce =2 then stress_parentdivorce =0;
stress_poverty = 2-n1q21a;
stress_edu = 2-edu2;
stress1 = stress_abuse + stress_parentdeath + stress_parentdivorce +mdd18 + nicotine18 + stress_poverty + stress_edu;
if stress1 < 5 then stress =stress1;
else if stress1 >= 5 then stress =5;
run;

/********************************************************************************/
/*           TABLE 1                                                           */
/********************************************************************************/
proc surveyfreq data=mydata;
tables nsex*bmi2 nsex*obese nsex*severeobese/chisq;
strata VARSTRAT;
cluster VARUNIT;
weight AUDWEIGHT;
run;

proc freq data=mydata;
  tables obese*childabuse stress;
run;
