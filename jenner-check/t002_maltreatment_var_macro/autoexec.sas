options obs=100;

/* --- Bundle setup ---------------------------------------------------------- */
/* The upstream maltreatment scoring reads the childhood-experience items       */
/* (N13Q1x physical neglect, N13Q1G/H verbal, N13Q1I/J physical abuse,          */
/* N13Q2x sexual abuse, N13Q3x emotional neglect) from the confidential NESARC  */
/* dataset. This bundle stands up a synthetic stand-in named mydata_bmi3 with    */
/* those items so the author's %var macro and CHPN/CHVB/CHPA/CHSA/CHEN derivation */
/* run unchanged. Item codes: 1=never .. 5=very often, 9=unknown.                */

data mydata_bmi3;
  input N13Q1A N13Q1B N13Q1C N13Q1D N13Q1E
        N13Q1G N13Q1H N13Q1I N13Q1J
        N13Q2A N13Q2B N13Q2C N13Q2D
        N13Q3A N13Q3B N13Q3C N13Q3D N13Q3E;
datalines;
1 1 1 1 1 1 1 1 1 1 1 1 1 5 5 5 5 5
2 3 1 1 2 2 1 2 1 1 1 1 1 4 4 5 4 5
5 4 3 2 5 3 4 4 3 2 1 1 1 1 1 2 1 1
1 1 1 1 1 4 5 5 5 5 5 5 5 5 5 5 5 5
3 2 4 1 1 1 1 2 1 1 1 1 1 3 4 3 4 3
2 2 2 2 2 1 1 1 1 1 1 1 1 5 5 5 5 5
9 9 9 9 9 1 1 1 1 1 1 1 1 9 9 9 9 9
4 5 4 3 4 5 4 5 4 3 2 1 1 1 1 1 1 1
1 1 1 1 1 1 1 1 1 2 2 2 2 4 4 4 4 4
2 1 3 1 1 3 1 4 1 1 1 1 1 2 2 2 2 2
5 5 5 5 5 5 5 5 5 5 5 5 5 1 1 1 1 1
1 2 1 1 1 1 2 1 2 1 1 1 1 5 4 5 4 5
3 3 3 3 3 2 2 3 2 2 1 1 1 3 3 3 3 3
1 1 1 1 1 1 1 4 5 1 1 1 1 5 5 5 5 5
2 4 2 1 1 1 3 1 1 1 2 1 1 2 4 2 1 2
;
run;
