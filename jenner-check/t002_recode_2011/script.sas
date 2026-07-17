/* Adapted from CODE_2011_23_BRFSS_SDH.sas (april-williams-phd/BRFSS_Social_Drivers),
   the 2011 recode block (lines 39-226 of the source).
   Original:
     libname BRFSS "PUT YOUR BRFSS PATH HERE";
     libname SDH_VAL "PUT YOUR SDH_VAL PATH HERE";
   Adapted: BRFSS points at WORK, and BRFSS.vet_2011 is built here as a small
   mock dataset shaped like the real BRFSS veteran extract (SEQNO, _LLCPWT,
   _STSTR, _PSU, _STATE, AGE, SEX, _MRACE, HISPANC2, GENHLTH, _RFHLTH, EDUCA,
   INCOME2, EMPLOY, MARITAL, NUMADULT, EMTSUPRT, MSCODE) instead of the
   confidential BRFSS microdata extract described in the README as
   "too large for github - available upon request". Every array index, IF/THEN
   recode rule, and KEEP statement below is unchanged from the source. */

libname BRFSS (WORK);

options FMTSEARCH=(BRFSS);

/* Mock BRFSS.vet_2011 -- one row per plausible respondent, using the same
   column names and value codings CODE_2011_23_BRFSS_SDH.sas expects for
   the 2011 array (SEQNO _LLCPWT _STSTR _PSU _STATE AGE SEX _MRACE HISPANC2
   GENHLTH _RFHLTH EDUCA INCOME2 EMPLOY MARITAL NUMADULT EMTSUPRT MSCODE). */
data BRFSS.vet_2011;
	input SEQNO _LLCPWT _STSTR _PSU _STATE AGE SEX _MRACE HISPANC2
	      GENHLTH _RFHLTH EDUCA INCOME2 EMPLOY MARITAL NUMADULT EMTSUPRT MSCODE;
	datalines;
1001 512.4 101 1 6  34 1 1 2 2 1 6 7 1 1 1 1 1
1002 388.9 102 2 6  61 2 6 2 3 1 4 5 2 3 2 1 4
1003 275.0 103 3 48 22 1 1 1 1 1 3 2 4 1 5 2 1
1004 620.3 104 4 48 77 2 6 2 4 2 6 3 5 5 3 1 5
1005 190.7 105 5 36 45 1 7 2 1 1 5 8 1 1 1 1 1
1006 305.2 106 6 36 83 2 2 2 5 2 2 1 6 2 2 9 4
1007 441.8 107 7 12 29 1 4 1 2 1 6 9 2 1 4 2 1
1008 260.5 108 8 12 52 2 5 2 3 1 1 6 8 4 1 7 5
;
run;

PROC FREQ DATA=BRFSS.VET_2011; TABLES MSCODE  ; RUN;


DATA BRFSS.B_2011;
	SET BRFSS.vet_2011;

/* Define arrays for old and new variables */
            array old_vars[19] SEQNO   _LLCPWT  _STSTR  _PSU  _STATE  AGE 	 SEX   _MRACE  HISPANC2   GENHLTH   _RFHLTH  EDUCA   INCOME2   EMPLOY   MARITAL   NUMADULT    EMTSUPRT AGE MSCODE;
            array new_vars[19] B_SEQNO B_LLCPWT B_STSTR B_PSU B_STATE B_AGEG5YR B_SEX B_RACE B_ETHNICITY B_GENHLTH B_RFHLTH B_SDH_COLLEGE B_SDH_INCOMEGT50K B_SDH_EmployedFTPT B_SDH_PARTNERED B_SDH_QTYHOUSE_GT1  B_SDH_SOCSUPPORT B_AGEG20YR B_RURAL;

            /* Loop through each variable in the arrays */
            do i = 1 to 19;
                new_vars[i] = old_vars[i];
                /* Add any recoding logic here, e.g., */
               /* recode AGE to match _AGEG5YR */
                if old_vars[6] = 7 then new_vars[6] = .;
                if old_vars[6] = 9 then new_vars[6] = .;
                if old_vars[6] >= 18 and old_vars[6] <= 24 then new_vars[6] = 1;
                if old_vars[6] >= 25 and old_vars[6] <= 29 then new_vars[6] = 2;
       			if old_vars[6] >= 30 and old_vars[6] <= 34 then new_vars[6] = 3;
       			if old_vars[6] >= 35 and old_vars[6] <= 39 then new_vars[6] = 4;
       			if old_vars[6] >= 40 and old_vars[6] <= 44 then new_vars[6] = 5;
       			if old_vars[6] >= 45 and old_vars[6] <= 49 then new_vars[6] = 6;
       			if old_vars[6] >= 50 and old_vars[6] <= 54 then new_vars[6] = 7;
       			if old_vars[6] >= 55 and old_vars[6] <= 59 then new_vars[6] = 8;
       			if old_vars[6] >= 60 and old_vars[6] <= 64 then new_vars[6] = 9;
       			if old_vars[6] >= 65 and old_vars[6] <= 69 then new_vars[6] = 10;
       			if old_vars[6] >= 70 and old_vars[6] <= 74 then new_vars[6] = 11;
       			if old_vars[6] >= 75 and old_vars[6] <= 79 then new_vars[6] = 12;
       			if old_vars[6] >= 80 then new_vars[6] = 13;

       			/* sex - no changes */

       			/* _MRACE RECODE TO MATCH MVP IN ALPHABETICAL ORDER
       			0=AMERICAN INDIAN OR ALASKA NATIVE
       			1=ASIAN
       			2=BLACK
       			3=NATIVE HAWAIIAN OR PACIFIC ISLANDER
       			4=OTHER
       			5=UNKNOWN << RECODE TO MISSING?
       			6=WHITE

       			** NEED TO CODE A 7=MULTI IN THE MVP DATA */
       			if old_vars[8] = 1 then new_vars[8] = 6; /* WHITE */
       			if old_vars[8] = 2 then new_vars[8] = 2; /* BLACK */
       			if old_vars[8] = 3 then new_vars[8] = 1; /* ASIAN */
       			if old_vars[8] = 4 then new_vars[8] = 3; /* NATIVE HAWAIIAN OR PACIFIC ISLANDER */
       			if old_vars[8] = 5 then new_vars[8] = 0; /* AMERICAN INDIAN OR ALASKA NATIVE */
       			if old_vars[8] = 6 then new_vars[8] = 4; /* OTHER */
       			if old_vars[8] = 7 then new_vars[8] = 7; /* MULTI */
       			if old_vars[8] = 77 then new_vars[8] = .; /* DON'T KNOW/NOT SURE --> BLANK */
       			if old_vars[8] = 99 then new_vars[8] = .; /* REFUSED --> BLANK */

        		 /* HISPANC2 (** NEED TO RECODE MVP TO MATCH THIS)
       			1=YES
       			2=NO */
       			if old_vars[9] = 7 then new_vars[9] = .; /* DONT KNOW --> BLANK */
      			if old_vars[9] = 9 then new_vars[9] = .; /* REFUSED --> BLANK */

        		 /* GENHLTH - ALREADY SAME AS MVP ; RECODE DON'T KNOW/REFUSED TO MISSING
        		 	1		Excellent
					2		Very Good
					3		Good
					4		Fair
					5		Poor*/
				if old_vars[10] = 7 then new_vars[10] = .; /* DONT KNOW --> BLANK */
      			if old_vars[10] = 9 then new_vars[10] = .; /* REFUSED --> BLANK */


				 /* _RFHLTH -  Adults with good or better health
				 NEED TO CODE A VAR LIKE THIS IN MVP ; RECODE DON'T KNOW/REFUSED TO MISSING
					1-Good or better health
					2-Fair or Poor Health
					9-Don't know/not sure*/
     			if old_vars[11] = 9 then new_vars[11] = .; /* DONT KNOW/REFUSED --> BLANK */

 				 /* EDUCA -  EDUCATION TO MATCH MVP SES_COLLEGE VARIABLE
 				 0=NO
 				 1=YES
				 RECODE DON'T KNOW/REFUSED TO MISSING
					*/
				if old_vars[12] = 1 then new_vars[12] = 0;
				if old_vars[12] = 2 then new_vars[12] = 0;
				if old_vars[12] = 3 then new_vars[12] = 0;
				if old_vars[12] = 4 then new_vars[12] = 0;
				if old_vars[12] = 5 then new_vars[12] = 1;
				if old_vars[12] = 6 then new_vars[12] = 1;
     			if old_vars[12] = 9 then new_vars[12] = .; /* DONT KNOW/REFUSED --> BLANK */

        		/* INCOME --- NEED TO RECODE MVP TO DO SDH_INCOMEGT50K (CHANGE FROM 60K)
        		MVP INCOME VALUES:
        			1		Less than $10,000
					2		$10,000 - $19,999
					3		$20,000 - $29,999
					4		$30,000 - $39,999
					5		$40,000 - $49,999 <--- THRESHOLD IN MVP FOR GT50K

					6		$50,000 - $59,999
					7		$60,000 - $74,999
					8		$75,000 - $99,999
					9		$100,000 - $149,999
					10		$150,000 or more
					99		Prefer not to answer
					.		Missing

					BRFSS VALUES:
					1-<10k
					2- 10-15k
					3- 15-20k
					4- 20-25k
					5- 25-35k
					6-35-50k <--- THRESHOLD IN MVP FOR GT50K
					7 - 50-75k
					8- >75k
					77 don't know/not sure
					99 refused*/

				if old_vars[13] = 1 then new_vars[13] = 0;
				if old_vars[13] = 2 then new_vars[13] = 0;
				if old_vars[13] = 3 then new_vars[13] = 0;
				if old_vars[13] = 4 then new_vars[13] = 0;
				if old_vars[13] = 5 then new_vars[13] = 0;
				if old_vars[13] = 6 then new_vars[13] = 0;	*<--- THRESHOLD IN MVP FOR GT50K;
				if old_vars[13] = 7 then new_vars[13] = 1;
				if old_vars[13] = 8 then new_vars[13] = 1;
     			if old_vars[13] = 77 then new_vars[13] = .; /* DONT KNOW --> BLANK */
     			if old_vars[13] = 99 then new_vars[13] = .; /* REFUSED --> BLANK */

    			/*EMPLOY  RECODE TO B_EMPLOYFTPT */
   				if old_vars[14] = 1 then new_vars[14] = 1;	*<--EMPLOYED FOR WAGES;
				if old_vars[14] = 2 then new_vars[14] = 1;  *<--SELF-EMPLOYED;
				if old_vars[14] = 3 then new_vars[14] = 0;
				if old_vars[14] = 4 then new_vars[14] = 0;
				if old_vars[14] = 5 then new_vars[14] = 0;
				if old_vars[14] = 6 then new_vars[14] = 0;
				if old_vars[14] = 7 then new_vars[14] = 0;
				if old_vars[14] = 8 then new_vars[14] = 0;
     			if old_vars[14] = 9 then new_vars[14] = .; /* REFUSED --> BLANK */

    			/*MARITAL - >> PARTNERED   */
    			if old_vars[15] = 1 then new_vars[15] = 1;	*<--MARRIED;
				if old_vars[15] = 2 then new_vars[15] = 0;
				if old_vars[15] = 3 then new_vars[15] = 0;
				if old_vars[15] = 4 then new_vars[15] = 0;
				if old_vars[15] = 5 then new_vars[15] = 0;
				if old_vars[15] = 6 then new_vars[15] = 1;	*<--6-a member of an unmarried couple;
     			if old_vars[15] = 9 then new_vars[15] = .; /* REFUSED --> BLANK */

    			/*NUMADULT - MATCH TO SDH_QTYHOUSE_GT1 */
     			if old_vars[16] = 1 then new_vars[16] = 0;	*<--ONLY 1 ADULT IN THE HOUSE;
				if old_vars[16] >1 then new_vars[16] = 1;

   				/*EMTSUPRT -- 100% MISSING FOR THIS YEAR CONSIDER IMPUTING*/
   				if old_vars[17] = 1 OR old_vars[17] = 2 then new_vars[17] = 1;	*<--USUALLY OR ALWAYS GET SOCIAL AND EMOTIONAL SUPPORT NEEDED;
				if old_vars[17] = 3 OR old_vars[17] = 4 OR old_vars[17] = 5  then new_vars[17] = 0;
				if old_vars[17] = 7 OR old_vars[17] = 9  then new_vars[17] = .;


				/* recode AGE to match _AGEG20YR */
				if old_vars[18] = 7 then new_vars[18] = .;
				if old_vars[18] = 9 then new_vars[18] = .;
                if old_vars[18] >= 18 and old_vars[18] <= 44 then new_vars[18] = 1;
                if old_vars[18] >= 45 and old_vars[18] <= 64 then new_vars[18] = 2;
       			if old_vars[18] >= 65 and old_vars[18] <= 84 then new_vars[18] = 3;
       			if old_vars[18] >= 85 					then new_vars[18] = 4;

					/* recode MSCODE to match M_RURAL */
				if (old_vars[19] = 1 OR old_vars[19] = 2 OR old_vars[19] = 3) then new_vars[19] = 1 ;/* URBAN = 1*/
				if (old_vars[19] = 4 OR old_vars[19] = 5) then new_vars[19] = 2; /* RURAL = 2*/
            end;

			B_YEAR = 2011;
            KEEP B_:;
        run;

RUN;

PROC FREQ DATA= brfss.b_2011;
TABLES B_YEAR B_STATE B_AGEG5YR B_RURAL B_SEX B_RACE B_ETHNICITY B_GENHLTH B_RFHLTH
B_SDH_COLLEGE B_SDH_INCOMEGT50K B_SDH_EmployedFTPT B_SDH_PARTNERED B_SDH_QTYHOUSE_GT1  B_SDH_SOCSUPPORT;
 RUN;
