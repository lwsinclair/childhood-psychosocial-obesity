options obs=200;

/* --- Bundle setup ---------------------------------------------------------- */
/* figures-tables.sas reads nesarc1.mydata_bmi0821 (the preprocessing output)   */
/* through a libname. This bundle stands up a synthetic stand-in at that stage   */
/* carrying the columns the figure/table derivation and the Table 1             */
/* PROC SURVEYFREQ read: the complex-survey design (VARSTRAT, VARUNIT,          */
/* AUDWEIGHT), bmi2, sex, the childhood-stress items and derived disorder flags. */
/* The author's derivation DATA step and survey-weighted crosstab then run       */
/* unchanged.                                                                     */

data mydata_bmi0821;
  input nsex bmi2 nage VARSTRAT VARUNIT AUDWEIGHT
        n1q8f n1q8h n1q8a chvb chpa chsa
        N1Q11A N1Q11B N1Q42A n1q21a edu2
        mdd18 anxiety18 ptsd18 alcohol18 nicotine18 drug18;
datalines;
1 2 24 1 1 4500 2 2 2 2 2 2 0 99 2 2 2 0 0 0 0 0 0
2 4 31 1 2 5200 1 2 1 1 2 2 1 20 1 1 1 1 0 0 0 1 0
1 5 48 1 1 3800 2 1 9 1 1 2 2 25 2 2 2 0 1 0 1 0 1
2 2 55 2 2 6100 2 2 2 2 2 2 0 99 2 2 2 1 0 0 0 0 0
1 4 38 2 1 4700 2 1 1 1 2 1 2 17 1 2 1 1 1 1 1 1 0
2 1 22 2 2 2900 2 2 2 2 2 2 0 99 2 1 1 0 0 0 0 0 0
1 4 44 3 1 5500 1 2 2 2 1 2 1 30 2 2 2 0 0 0 0 0 0
2 5 29 3 2 4100 2 2 9 1 2 2 0 99 2 2 1 0 1 0 0 1 0
1 2 51 4 1 3300 2 1 1 1 1 1 4 22 2 1 2 1 0 1 0 0 1
2 4 19 4 2 4800 2 2 2 2 2 2 0 99 2 2 1 0 0 0 1 1 0
1 5 63 5 1 5900 1 1 2 1 2 2 2 24 2 2 2 0 0 0 0 0 0
2 2 35 5 2 3700 2 2 1 1 1 2 1 29 2 2 1 1 1 0 1 1 1
1 4 27 6 1 4400 2 2 2 2 2 2 0 99 2 1 1 0 0 0 0 0 0
2 5 72 6 2 5100 2 1 9 1 1 1 5 26 2 2 2 0 1 1 0 0 0
1 2 41 7 1 3600 1 2 1 1 2 2 1 18 1 2 1 1 0 0 1 1 0
2 4 58 7 2 6300 2 2 2 2 2 2 0 99 2 2 2 0 0 0 0 0 0
1 5 33 8 1 4200 2 1 1 1 1 2 0 99 2 2 1 0 1 0 0 1 1
2 2 46 8 2 3900 2 2 2 2 2 2 1 27 2 1 1 1 0 1 1 0 0
1 4 25 9 1 5300 1 2 9 1 2 1 0 99 2 2 1 0 0 0 0 0 0
2 5 30 9 2 4600 2 2 1 1 1 2 2 19 2 2 2 0 1 0 1 1 1
1 2 49 10 1 3100 2 1 2 2 2 2 3 21 2 2 1 0 0 0 0 0 0
2 4 61 10 2 5700 2 2 1 1 2 2 1 31 2 2 2 1 1 0 0 0 0
1 5 23 11 1 4900 1 2 2 2 1 1 0 99 1 1 1 0 0 1 1 1 0
2 2 40 11 2 3500 2 2 9 1 2 2 2 23 2 2 2 0 0 0 0 0 0
1 4 54 12 1 5400 2 1 1 1 1 2 1 28 2 2 1 1 1 0 0 1 1
2 5 28 12 2 4000 2 2 2 2 2 2 0 99 2 2 2 0 0 0 0 0 0
1 2 37 13 1 4300 1 2 1 1 2 2 1 20 2 1 1 0 1 0 1 0 0
2 4 66 13 2 6000 2 1 2 2 1 2 3 30 2 2 1 1 0 1 0 1 1
1 5 32 14 1 3800 2 2 9 1 2 1 0 99 2 2 1 0 0 0 0 0 0
2 2 26 14 2 4500 2 2 1 1 1 2 1 24 1 2 2 1 1 0 1 1 0
;
run;
