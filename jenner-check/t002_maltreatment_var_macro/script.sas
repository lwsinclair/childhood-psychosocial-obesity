/* Adapted from CODE/pre-processing.sas (MHDS-NYSPI-CU/childhood-psychosocial-obesity) */
/* Author's childhood-maltreatment scoring: the %var recode macro and the              */
/* CHPN / CHVB / CHPA / CHSA / CHEN derivations plus the CHPNA and CHVAEN composites,   */
/* run against the synthetic stand-in defined in autoexec.sas.                          */

/*the following code is for final_inhouse_102015 (big data set). it uses . instead of 9*/
%macro var(var1, var2);
        if &var1^=. then &var2=&var1; else &var2=100;
%mend var;

data mydata_bmi4;
set mydata_bmi3;
        /*Physical neglect*/
        %var(N13Q1A, chpn1);
        %var(N13Q1B, chpn2);
        %var(N13Q1C, chpn3);
        %var(N13Q1D, chpn4);
        %var(N13Q1E, chpn5);
    chpntotal = chpn1 + chpn2 + chpn3 + chpn4 + chpn5;
        if mod(chpntotal,100)>10 then CHPN=1;
        else if (chpntotal <100) then CHPN=2;
        else CHPN =.;

        /*Verbal abuse*/
        if N13Q1G  in (3,4,5) or N13Q1H  in (3,4,5) then CHVB=1;
        else if N13Q1G  in (1,2) and N13Q1H  in (1,2) then CHVB=2;
        else CHVB =.;

        /*Physical abuse*/
        if N13Q1I  in (4,5) or N13Q1J in (3,4,5) then CHPA=1;
        else if N13Q1I  in (1,2,3) or N13Q1J in (1,2) then CHPA=2;
        else CHPA =.;

        /*Sexual abuse*/
        if N13Q2A  in (2,3,4,5) or N13Q2B in (2,3,4,5) or N13Q2C in (2,3,4,5) or N13Q2D in (2,3,4,5) then CHSA=1;
        else if N13Q2A  in (1) and N13Q2B in (1) and N13Q2C in (1) and N13Q2D in (1 )then CHSA=2;
        else CHSA =.;

        /*Emotional neglect*/
        %var(N13Q3A, chen1);
        %var(N13Q3B, chen2);
        %var(N13Q3C, chen3);
        %var(N13Q3D, chen4);
        %var(N13Q3E, chen5);
        chentotal = chen1 + chen2 + chen3 + chen4 + chen5;
        if chentotal<15 then CHEN=1;
        else if mod(chentotal,100) >= 15 then CHEN=2;
        else CHEN =.;

/*Physical neglect/abuse*/
if CHPN=1 or CHPA=1 then CHPNA=1; else
if CHPN=2 and CHPA=2 then CHPNA=2;

/*Verbal abuse/emotional neglect*/
if CHVB=1 or CHEN=1 then CHVAEN=1; else
if CHVB=2 and CHEN=2 then CHVAEN=2;
run;

proc print data=mydata_bmi4;
  var chpntotal CHPN CHVB CHPA CHSA chentotal CHEN CHPNA CHVAEN;
run;

proc freq data=mydata_bmi4;
  tables CHPN CHVB CHPA CHSA CHEN CHPNA CHVAEN;
run;
