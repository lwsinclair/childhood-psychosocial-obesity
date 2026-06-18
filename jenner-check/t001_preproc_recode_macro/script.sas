/* Adapted from CODE/pre-processing.sas (MHDS-NYSPI-CU/childhood-psychosocial-obesity) */
/* Author's BMI computation, age/education recoding, and the %NEW1 "disorder before  */
/* age 18" macro, run against the synthetic stand-in defined in autoexec.sas.         */

DATA mydata_bmi(KEEP=
 CASEID NSEX NAGE NEDUC NFEET NINCHES NPOUNDS
 N1Q42A N1Q11A N1Q11B N1Q21A N1Q2B
 age1 edu1 bmi overweight edu2 bmi1 edu3 earlykid
 mdd18 gad18 alcohol18 nicotine18
);
set test1;

/*the following code is for any disorder before 18*/
%MACRO NEW1(VAR1= ,VAR2= ,NVAR= );
IF &VAR1=1 and &VAR2>0 and &VAR2<18 THEN &NVAR=1; ELSE &NVAR=0;
%MEND;

%NEW1(var1=lmddisorder,var2=N4AQ6A,nvar=mdd18);
%NEW1(VAR1=lgadind ,VAR2=N9Q6A ,NVAR=gad18 );
%NEW1(VAR1=lifeaud5 ,VAR2=N2BQ2D,NVAR=alcohol18 );
%NEW1(VAR1=lnicdep5 ,VAR2=N3AQ10D  ,NVAR=nicotine18 );

/*the following 3 lines of code remove subjects with missing weight or height*/
 if npounds eq . then delete;
 if nfeet eq 9 then delete;
 if ninches eq 99 then delete;

 /*the following if sentence divides the original age into 4 group, 18-34,35-49,50-64 and 65+*/
 if nage <35 then age1 =1;
 else if nage < 50 then age1=2;
 else if nage < 65 then age1=3;
 else age1 =4;

 /*the following if sentence divides the original education year into 4 sentence*/
 if neduc < 8 then edu1 =1;
 else if neduc < 10 then edu1 =2;
 else if neduc < 12 then edu1 =3;
 else edu1=4;

 /*claculation of bmi*/
 bmi = npounds*0.45/((12*nfeet+ninches)*0.025)**2;
 if bmi <= 25 then overweight =0;
 else overweight =1;

 /*divide the subjects into the following group based on bmi*/
 if bmi  <18.5 then bmi1=1;
 else if bmi <25 then bmi1=2;
 else if bmi < 30 then bmi1=3;
 else if bmi < 40 then bmi1 = 4;
 else bmi1 =5;

 /*childhood economical status*/
 if N1Q42A = 9 then N1Q42A =.;

 /*two type of educaton year, <HS or HS and more*/
 if neduc <8 then edu2 =1;
 else edu2 =2;

 /*two type of education year, <BS and BS or more*/
 if neduc >=12 then edu3 =2;
 else edu3 =1;

 if N1Q11A = 99 then earlykid = .;  /*with early kid (<=19)*/
 else if N1Q11A = 0 then earlykid = 0;
 else if N1Q11B = 99 then earlykid = .;
 else if N1Q11B >= 18 then earlykid = 0;
 else earlykid =1;

 if N1Q21A  = 9 then N1Q21A = .; /*kid economic status*/
 if n1q2b =9 then n1q2b =.;
RUN;

proc print data=mydata_bmi(obs=10);
  var CASEID NSEX NAGE bmi bmi1 overweight age1 edu1 edu2 earlykid mdd18 nicotine18;
run;

proc means data=mydata_bmi n mean min max;
  var bmi age1 edu1;
run;

proc freq data=mydata_bmi;
  tables bmi1 overweight age1*edu2;
run;
