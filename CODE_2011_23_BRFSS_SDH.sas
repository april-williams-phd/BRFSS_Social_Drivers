/* 
AUTHOR: APRIL R WILLIAMS - APRIL.WILLIAMS.PHD@GMAIL.COM
DATE: SEPTEMBER 2, 2025
USED TO RECODE SOCIAL DRIVERS OF HEALTH (SDH) VARIABLES FOR BEHAVIORAL RISK FACTOR SURVEILLANCE SYSTEM (BRFSS) 2011-2023


INPUT FILES (too large for github - available upon request): 

SOCIAL DRIVER VARIABLES FOR RESPONDENTS OF BRFSS WHO SELF-REPORT VETERAN STATUS 2011-2023:

			BRFSS.vet_2011
			BRFSS.vet_2012
			BRFSS.vet_2013
			BRFSS.vet_2014
			BRFSS.vet_2015
			BRFSS.vet_2016
			BRFSS.vet_2017
			BRFSS.vet_2018 
			BRFSS.vet_2019
			BRFSS.vet_2020
			BRFSS.vet_2021
			BRFSS.vet_2022
			BRFSS.vet_2023


OUTPUT FILES:
		- ANALYTIC DATASET ***BRFSS.B_11_23
				- INCLUDES DEMOGRAPHICS
				- year 
				- survey weights - divided by 13
				- RECODED SDH VARIABLES FOR DICHOTOMOUS HI VS LOW SDH
				
		- TABLE 1 OF DEMOGRAPHICS AND SDH FOR all years
		- Table 1 of these variables by State 
		- 
			


libname BRFSS "PUT YOUR BRFSS PATH HERE";

libname SDH_VAL "PUT YOUR SDH_VAL PATH HERE";

Options FMTSEARCH=(BRFSS);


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



DATA BRFSS.B_2012; 
	SET BRFSS.vet_2012; 

/* Define arrays for old and new variables */
            array old_vars[19] SEQNO 	  _LLCPWT  _STSTR  _PSU  _STATE  AGE 	 SEX   _MRACE  HISPANC2   GENHLTH   _RFHLTH  EDUCA   INCOME2   EMPLOY   MARITAL   NUMADULT    EMTSUPRT AGE MSCODE;
            array new_vars[19] B_SEQNO B_LLCPWT B_STSTR B_PSU B_STATE	B_AGEG5YR	B_sex	B_RACE	B_ETHNICITY B_GENHLTH	B_RFHLTH	B_SDH_COLLEGE	B_SDH_INCOMEGT50K	B_SDH_EmployedFTPT	B_SDH_PARTNERED	B_SDH_QTYHOUSE_GT1	B_SDH_SOCSUPPORT B_AGEG20YR B_RURAL;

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
         		 
				/* income  RECODE TO B_SDH_INCOMEGT50K*/								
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

			B_YEAR = 2012;
            KEEP B_:;
        run;
        
RUN;

PROC FREQ DATA= brfss.b_2012; 
TABLES B_AGEG5YR B_RURAL B_SEX B_RACE B_ETHNICITY B_GENHLTH B_RFHLTH 
B_SDH_COLLEGE B_SDH_INCOMEGT50K B_SDH_EmployedFTPT B_SDH_PARTNERED B_SDH_QTYHOUSE_GT1  B_SDH_SOCSUPPORT; 
 RUN;

DATA BRFSS.B_2013; 
	SET BRFSS.vet_2013; 

/* Define arrays for old and new variables */
            array old_vars[19] SEQNO 	  _LLCPWT  _STSTR  _PSU  _STATE	_AGEG5YR	sex	_MRACE1	_HISPANC	GENHLTH	_RFHLTH	EDUCA	INCOME2	EMPLOY1	MARITAL	NUMADULT	EMTSUPRT _AGEG5YR MSCODE;
            array new_vars[19] B_SEQNO B_LLCPWT B_STSTR B_PSU B_STATE	B_AGEG5YR	B_sex	B_RACE	B_ETHNICITY	B_GENHLTH	B_RFHLTH	B_SDH_COLLEGE	B_SDH_INCOMEGT50K	B_SDH_EmployedFTPT	B_SDH_PARTNERED	B_SDH_QTYHOUSE_GT1	B_SDH_SOCSUPPORT B_AGEG20YR B_RURAL;

           /* Loop through each variable in the arrays */
            do i = 1 to 19;
                new_vars[i] = old_vars[i];
                /* Add any recoding logic here, e.g., */
                /*  AGE  */
                if old_vars[6] = 14 then new_vars[6] = .;
 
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
       			if old_vars[8] = 3 then new_vars[8] = 0; /* AMERICAN INDIAN OR ALASKA NATIVE */
       			if old_vars[8] = 4 then new_vars[8] = 1; /* ASIAN */
       			if old_vars[8] = 5 then new_vars[8] = 3; /* NATIVE HAWAIIAN OR PACIFIC ISLANDER */	
       			if old_vars[8] = 6 then new_vars[8] = 4; /* OTHER */
       			if old_vars[8] = 7 then new_vars[8] = 7; /* MULTI */
       			if old_vars[8] = 77 then new_vars[8] = .; /* DON'T KNOW/NOT SURE --> BLANK */                
       			if old_vars[8] = 99 then new_vars[8] = .; /* REFUSED --> BLANK */                
 
                /* HISPANC (** NEED TO RECODE MVP TO MATCH THIS)  
       			1=YES
       			2=NO */
       			if old_vars[9] = 7 then new_vars[9] = .; /* DONT KNOW --> BLANK */
      			if old_vars[9] = 9 then new_vars[9] = .; /* REFUSED --> BLANK */          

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
 
 				/* income  RECODE TO B_SDH_INCOMEGT50K*/								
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
     
    			/*EMTSUPRT */ 
   				if old_vars[17] = 1 OR old_vars[17] = 2 then new_vars[17] = 1;	*<--USUALLY OR ALWAYS GET SOCIAL AND EMOTIONAL SUPPORT NEEDED;
				if old_vars[17] = 3 OR old_vars[17] = 4 OR old_vars[17] = 5  then new_vars[17] = 0;  	
				if old_vars[17] = 7 OR old_vars[17] = 9  then new_vars[17] = .;  	    

				/* recode _AGEG5YR to match _AGEG20YR */
				if old_vars[18] >= 1 AND  old_vars[18] <= 5 then new_vars[18] = 1;
				if old_vars[18] >= 6 AND  old_vars[18] <= 9 then new_vars[18] = 2;
				if old_vars[18] >= 10 AND  old_vars[18] <= 12 then new_vars[18] = 3;
				if old_vars[18] = 13 then new_vars[18] = 4;
				if old_vars[18] = 14 then new_vars[18] = .;
          
					/* recode MSCODE to match M_RURAL */
				if (old_vars[19] = 1 OR old_vars[19] = 2 OR old_vars[19] = 3) then new_vars[19] = 1 ;/* URBAN = 1*/
				if (old_vars[19] = 4 OR old_vars[19] = 5) then new_vars[19] = 2; /* RURAL = 2*/
     
            end;

			B_YEAR = 2013;
            KEEP B_:;
        run;
        
RUN;

PROC FREQ DATA= brfss.b_2013; 
TABLES B_AGEG5YR B_RURAL B_AGEG20YR B_SEX B_RACE B_ETHNICITY B_GENHLTH B_RFHLTH 
B_SDH_COLLEGE B_SDH_INCOMEGT50K B_SDH_EmployedFTPT B_SDH_PARTNERED B_SDH_QTYHOUSE_GT1  B_SDH_SOCSUPPORT; 
 RUN;

DATA BRFSS.B_2014; 
	SET BRFSS.vet_2014; 

/* Define arrays for old and new variables */
            array old_vars[19] SEQNO 	  _LLCPWT  _STSTR  _PSU  _STATE	_AGEG5YR	sex	_MRACE1	_HISPANC	GENHLTH	_RFHLTH	EDUCA	INCOME2	EMPLOY1	MARITAL	NUMADULT	EMTSUPRT _AGEG5YR MSCODE;
            array new_vars[19] B_SEQNO B_LLCPWT B_STSTR B_PSU B_STATE	B_AGEG5YR	B_sex	B_RACE	B_ETHNICITY	B_GENHLTH	B_RFHLTH	B_SDH_COLLEGE	B_SDH_INCOMEGT50K	B_SDH_EmployedFTPT	B_SDH_PARTNERED	B_SDH_QTYHOUSE_GT1	B_SDH_SOCSUPPORT B_AGEG20YR B_RURAL;

           /* Loop through each variable in the arrays */
            do i = 1 to 19;
                new_vars[i] = old_vars[i];
                /* Add any recoding logic here, e.g., */
                /*  AGE  */
                if old_vars[6] = 14 then new_vars[6] = .;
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
       			if old_vars[8] = 3 then new_vars[8] = 0; /* AMERICAN INDIAN OR ALASKA NATIVE */
       			if old_vars[8] = 4 then new_vars[8] = 1; /* ASIAN */
       			if old_vars[8] = 5 then new_vars[8] = 3; /* NATIVE HAWAIIAN OR PACIFIC ISLANDER */	
       			if old_vars[8] = 6 then new_vars[8] = 4; /* OTHER */
       			if old_vars[8] = 7 then new_vars[8] = 7; /* MULTI */
       			if old_vars[8] = 77 then new_vars[8] = .; /* DON'T KNOW/NOT SURE --> BLANK */                
       			if old_vars[8] = 99 then new_vars[8] = .; /* REFUSED --> BLANK */  
       			
       			/* HISPANC (** NEED TO RECODE MVP TO MATCH THIS)  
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
    
 				/* income  RECODE TO B_SDH_INCOMEGT50K*/								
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
     
  				/*EMTSUPRT */ 
   				if old_vars[17] = 1 OR old_vars[17] = 2 then new_vars[17] = 1;	*<--USUALLY OR ALWAYS GET SOCIAL AND EMOTIONAL SUPPORT NEEDED;
				if old_vars[17] = 3 OR old_vars[17] = 4 OR old_vars[17] = 5  then new_vars[17] = 0;  	
				if old_vars[17] = 7 OR old_vars[17] = 9  then new_vars[17] = .;  	           
 
				/* recode _AGEG5YR to match _AGEG20YR */
				if old_vars[18] >= 1 AND  old_vars[18] <= 5 then new_vars[18] = 1;
				if old_vars[18] >= 6 AND  old_vars[18] <= 9 then new_vars[18] = 2;
				if old_vars[18] >= 10 AND  old_vars[18] <= 12 then new_vars[18] = 3;
				if old_vars[18] = 13 then new_vars[18] = 4;
				if old_vars[18] = 14 then new_vars[18] = .;             

	
					/* recode MSCODE to match M_RURAL */
				if (old_vars[19] = 1 OR old_vars[19] = 2 OR old_vars[19] = 3) then new_vars[19] = 1 ;/* URBAN = 1*/
				if (old_vars[19] = 4 OR old_vars[19] = 5) then new_vars[19] = 2; /* RURAL = 2*/

end;
			B_YEAR = 2014;
            KEEP B_:;
        run;
        
RUN;

PROC FREQ DATA= brfss.b_2014; 
TABLES B_AGEG5YR B_RURAL B_SEX B_RACE B_ETHNICITY B_GENHLTH B_RFHLTH 
B_SDH_COLLEGE B_SDH_INCOMEGT50K B_SDH_EmployedFTPT B_SDH_PARTNERED B_SDH_QTYHOUSE_GT1  B_SDH_SOCSUPPORT; 
 RUN;

DATA BRFSS.B_2015; 
	SET BRFSS.vet_2015; 

/* Define arrays for old and new variables */
            array old_vars[19] SEQNO 	  _LLCPWT  _STSTR  _PSU  _STATE	_AGEG5YR	sex	_MRACE1	_HISPANC	GENHLTH	_RFHLTH	EDUCA	INCOME2	EMPLOY1	MARITAL	NUMADULT	EMTSUPRT _AGEG5YR MSCODE ;
            array new_vars[19] B_SEQNO B_LLCPWT B_STSTR B_PSU B_STATE	B_AGEG5YR	B_sex	B_RACE	B_ETHNICITY	B_GENHLTH	B_RFHLTH	B_SDH_COLLEGE	B_SDH_INCOMEGT50K	B_SDH_EmployedFTPT	B_SDH_PARTNERED	B_SDH_QTYHOUSE_GT1	B_SDH_SOCSUPPORT B_AGEG20YR B_RURAL;

           /* Loop through each variable in the arrays */
            do i = 1 to 19;
                new_vars[i] = old_vars[i];
                /* Add any recoding logic here, e.g., */
                /*  AGE  */
                if old_vars[6] = 14 then new_vars[6] = .;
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
       			if old_vars[8] = 3 then new_vars[8] = 0; /* AMERICAN INDIAN OR ALASKA NATIVE */
       			if old_vars[8] = 4 then new_vars[8] = 1; /* ASIAN */
       			if old_vars[8] = 5 then new_vars[8] = 3; /* NATIVE HAWAIIAN OR PACIFIC ISLANDER */	
       			if old_vars[8] = 6 then new_vars[8] = 4; /* OTHER */
       			if old_vars[8] = 7 then new_vars[8] = 7; /* MULTI */
       			if old_vars[8] = 77 then new_vars[8] = .; /* DON'T KNOW/NOT SURE --> BLANK */                
       			if old_vars[8] = 99 then new_vars[8] = .; /* REFUSED --> BLANK */  
                /* HISPANC (** NEED TO RECODE MVP TO MATCH THIS)  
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
    
				/* income  RECODE TO B_SDH_INCOMEGT50K*/								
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
     
  				/*EMTSUPRT */ 
   				if old_vars[17] = 1 OR old_vars[17] = 2 then new_vars[17] = 1;	*<--USUALLY OR ALWAYS GET SOCIAL AND EMOTIONAL SUPPORT NEEDED;
				if old_vars[17] = 3 OR old_vars[17] = 4 OR old_vars[17] = 5  then new_vars[17] = 0;  	
				if old_vars[17] = 7 OR old_vars[17] = 9  then new_vars[17] = .;  	           
   

				/* recode _AGEG5YR to match _AGEG20YR */
				if old_vars[18] >= 1 AND  old_vars[18] <= 5 then new_vars[18] = 1;
				if old_vars[18] >= 6 AND  old_vars[18] <= 9 then new_vars[18] = 2;
				if old_vars[18] >= 10 AND  old_vars[18] <= 12 then new_vars[18] = 3;
				if old_vars[18] = 13 then new_vars[18] = 4;
				if old_vars[18] = 14 then new_vars[18] = .;

				
					/* recode MSCODE to match M_RURAL */
				if (old_vars[19] = 1 OR old_vars[19] = 2 OR old_vars[19] = 3) then new_vars[19] = 1 ;/* URBAN = 1*/
				if (old_vars[19] = 4 OR old_vars[19] = 5) then new_vars[19] = 2; /* RURAL = 2*/


end;
			B_YEAR = 2015;
            KEEP B_:;
        run;
        
RUN;

PROC FREQ DATA= brfss.b_2015; 
TABLES B_AGEG5YR B_RURAL B_SEX B_RACE B_ETHNICITY B_GENHLTH B_RFHLTH 
B_SDH_COLLEGE B_SDH_INCOMEGT50K B_SDH_EmployedFTPT B_SDH_PARTNERED B_SDH_QTYHOUSE_GT1  B_SDH_SOCSUPPORT; 
 RUN;
 
PROC CONTENTS DATA=BRFSS.B_2015; RUN;
DATA BRFSS.VET_2106SUB; SET BRFSS.vet_2016; 
KEEP SEQNO  	_LLCPWT  	_STSTR  _PSU  _STATE	_AGEG5YR 	sex		_MRACE1		_HISPANC 	GENHLTH 	_RFHLTH	 	EDUCA	 	INCOME2 	EMPLOY1	 	MARITAL 	NUMADULT 	EMTSUPRT;
RUN;
PROC CONTENTS DATA=BRFSS.VET_2106SUB; RUN;

/* SEQNO MUST HAVE CHANGED FORMAT - ARRAYS NEED TO ALL BE SAME TYPE OF DATA*/
DATA BRFSS.vet_2016;  SET BRFSS.vet_2016; 
	OLD_SEQNO = SEQNO;
	NUM_SEQNO=INPUT(SEQNO, 8.);
	SEQNO=NUM_SEQNO;
RUN;

PROC CONTENTS DATA=BRFSS.vet_2016; RUN;
PROC FREQ DATA = BRFSS.vet_2016;
TABLES 
/*SEQNO  	_LLCPWT  	_STSTR  _PSU  */
_STATE	_AGEG5YR 	sex		_MRACE1		_HISPANC 	GENHLTH 	_RFHLTH	 	EDUCA	 	INCOME2 	EMPLOY1	 	MARITAL 	NUMADULT 	EMTSUPRT;
RUN;

            
DATA BRFSS.B_2016; 
	SET BRFSS.vet_2016; 

/* Define arrays for old and new variables */
            array old_vars[19] NUM_SEQNO  	_LLCPWT  	_STSTR  _PSU  _STATE	_AGEG5YR 	sex		_MRACE1		_HISPANC 	GENHLTH 	_RFHLTH	 	EDUCA	 	INCOME2 	EMPLOY1	 	MARITAL 	NUMADULT 	EMTSUPRT _AGEG5YR MSCODE;
            array new_vars[19] B_SEQNO  B_LLCPWT  B_STSTR  B_PSU  B_STATE 	B_AGEG5YR 	B_sex 	B_RACE 	B_ETHNICITY 	B_GENHLTH 	B_RFHLTH 	B_SDH_COLLEGE 	B_SDH_INCOMEGT50K	 B_SDH_EmployedFTPT 	B_SDH_PARTNERED 	B_SDH_QTYHOUSE_GT1 	B_SDH_SOCSUPPORT B_AGEG20YR B_RURAL;

           /* Loop through each variable in the arrays */
            do i = 1 to 19;
                new_vars[i] = old_vars[i];
                /* Add any recoding logic here, e.g., */
               /*  AGE  */
                if old_vars[6] = 14 then new_vars[6] = .;

 				/* sex - recode refuse to missing */
       			if old_vars[7] = 9 then new_vars[7] = .;
       		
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
       			if old_vars[8] = 3 then new_vars[8] = 0; /* AMERICAN INDIAN OR ALASKA NATIVE */
       			if old_vars[8] = 4 then new_vars[8] = 1; /* ASIAN */
       			if old_vars[8] = 5 then new_vars[8] = 3; /* NATIVE HAWAIIAN OR PACIFIC ISLANDER */	
       			if old_vars[8] = 6 then new_vars[8] = 4; /* OTHER */
       			if old_vars[8] = 7 then new_vars[8] = 7; /* MULTI */
       			if old_vars[8] = 77 then new_vars[8] = .; /* DON'T KNOW/NOT SURE --> BLANK */                
       			if old_vars[8] = 99 then new_vars[8] = .; /* REFUSED --> BLANK */  
       		
       		    /* HISPANC (** NEED TO RECODE MVP TO MATCH THIS)  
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
 
 				/* income  RECODE TO B_SDH_INCOMEGT50K*/								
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
     
  			/*EMTSUPRT */ 
   				if old_vars[17] = 1 OR old_vars[17] = 2 then new_vars[17] = 1;	*<--USUALLY OR ALWAYS GET SOCIAL AND EMOTIONAL SUPPORT NEEDED;
				if old_vars[17] = 3 OR old_vars[17] = 4 OR old_vars[17] = 5  then new_vars[17] = 0;  	
				if old_vars[17] = 7 OR old_vars[17] = 9  then new_vars[17] = .;  	           


				/* recode _AGEG5YR to match _AGEG20YR */
				if old_vars[18] >= 1 AND  old_vars[18] <= 5 then new_vars[18] = 1;
				if old_vars[18] >= 6 AND  old_vars[18] <= 9 then new_vars[18] = 2;
				if old_vars[18] >= 10 AND  old_vars[18] <= 12 then new_vars[18] = 3;
				if old_vars[18] = 13 then new_vars[18] = 4;
				if old_vars[18] = 14 then new_vars[18] = .; 

				
					/* recode MSCODE to match M_RURAL */
				if (old_vars[19] = 1 OR old_vars[19] = 2 OR old_vars[19] = 3) then new_vars[19] = 1 ;/* URBAN = 1*/
				if (old_vars[19] = 4 OR old_vars[19] = 5) then new_vars[19] = 2; /* RURAL = 2*/

            end;
			B_YEAR = 2016;
            KEEP B_:;
        run;
        
RUN;

PROC FREQ DATA= brfss.b_2016; 
TABLES B_AGEG5YR B_RURAL B_SEX B_RACE B_ETHNICITY B_GENHLTH B_RFHLTH 
B_SDH_COLLEGE B_SDH_INCOMEGT50K B_SDH_EmployedFTPT B_SDH_PARTNERED B_SDH_QTYHOUSE_GT1  B_SDH_SOCSUPPORT; 
 RUN;
 
/* SEQNO MUST HAVE CHANGED FORMAT - ARRAYS NEED TO ALL BE SAME TYPE OF DATA*/
DATA BRFSS.vet_2017;  SET BRFSS.vet_2017; 
	OLD_SEQNO = SEQNO;
	NUM_SEQNO=INPUT(SEQNO, 8.);
	SEQNO=NUM_SEQNO;
RUN;

DATA BRFSS.B_2017; 
	SET BRFSS.vet_2017; 

/* Define arrays for old and new variables */
            array old_vars[19] NUM_SEQNO 	  _LLCPWT  _STSTR  _PSU  _STATE	_AGEG5YR	sex	_MRACE1	_HISPANC	GENHLTH	_RFHLTH EDUCA	INCOME2	EMPLOY1	MARITAL	NUMADULT	EMTSUPRT _AGEG5YR MSCODE;
            array new_vars[19] B_SEQNO B_LLCPWT B_STSTR B_PSU B_STATE	B_AGEG5YR	B_sex	B_RACE	B_ETHNICITY	B_GENHLTH	B_RFHLTH	B_SDH_COLLEGE	B_SDH_INCOMEGT50K	B_SDH_EmployedFTPT	B_SDH_PARTNERED	B_SDH_QTYHOUSE_GT1	B_SDH_SOCSUPPORT B_AGEG20YR B_RURAL;
       
           /* Loop through each variable in the arrays */
            do i = 1 to 19;
                new_vars[i] = old_vars[i];
                /* Add any recoding logic here, e.g., */
                 /*  AGE  */
                if old_vars[6] = 14 then new_vars[6] = .;
                
                /* sex - recode refuse to missing */
       			if old_vars[7] = 9 then new_vars[7] = .;
     
     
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
       			if old_vars[8] = 3 then new_vars[8] = 0; /* AMERICAN INDIAN OR ALASKA NATIVE */
       			if old_vars[8] = 4 then new_vars[8] = 1; /* ASIAN */
       			if old_vars[8] = 5 then new_vars[8] = 3; /* NATIVE HAWAIIAN OR PACIFIC ISLANDER */	
       			if old_vars[8] = 6 then new_vars[8] = 4; /* OTHER */
       			if old_vars[8] = 7 then new_vars[8] = 7; /* MULTI */
       			if old_vars[8] = 77 then new_vars[8] = .; /* DON'T KNOW/NOT SURE --> BLANK */                
       			if old_vars[8] = 99 then new_vars[8] = .; /* REFUSED --> BLANK */  
       			
       			/* HISPANC (** NEED TO RECODE MVP TO MATCH THIS)  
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
         			
 				/* income  RECODE TO B_SDH_INCOMEGT50K*/								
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
     
   				/*EMTSUPRT */ 
   				if old_vars[17] = 1 OR old_vars[17] = 2 then new_vars[17] = 1;	*<--USUALLY OR ALWAYS GET SOCIAL AND EMOTIONAL SUPPORT NEEDED;
				if old_vars[17] = 3 OR old_vars[17] = 4 OR old_vars[17] = 5  then new_vars[17] = 0;  	
				if old_vars[17] = 7 OR old_vars[17] = 9  then new_vars[17] = .;  	           


				/* recode _AGEG5YR to match _AGEG20YR */
				if old_vars[18] >= 1 AND  old_vars[18] <= 5 then new_vars[18] = 1;
				if old_vars[18] >= 6 AND  old_vars[18] <= 9 then new_vars[18] = 2;
				if old_vars[18] >= 10 AND  old_vars[18] <= 12 then new_vars[18] = 3;
				if old_vars[18] = 13 then new_vars[18] = 4;
				if old_vars[18] = 14 then new_vars[18] = .;

									/* recode MSCODE to match M_RURAL */
				if (old_vars[19] = 1 OR old_vars[19] = 2 OR old_vars[19] = 3) then new_vars[19] = 1 ;/* URBAN = 1*/
				if (old_vars[19] = 4 OR old_vars[19] = 5) then new_vars[19] = 2; /* RURAL = 2*/

            end;
			B_YEAR = 2017;
            KEEP B_:;
        run;
        
RUN;

PROC FREQ DATA= brfss.b_2017; 
TABLES B_AGEG5YR B_RURAL B_SEX B_RACE B_ETHNICITY B_GENHLTH B_RFHLTH 
B_SDH_COLLEGE B_SDH_INCOMEGT50K B_SDH_EmployedFTPT B_SDH_PARTNERED B_SDH_QTYHOUSE_GT1  B_SDH_SOCSUPPORT; 
 RUN;
 
/* SEQNO MUST HAVE CHANGED FORMAT - ARRAYS NEED TO ALL BE SAME TYPE OF DATA
NEED TO ADD EMTSUPRT*/
DATA BRFSS.vet_2018;  SET BRFSS.vet_2018; 
	OLD_SEQNO = SEQNO;
	NUM_SEQNO=INPUT(SEQNO, 8.);
	SEQNO=NUM_SEQNO;
	EMTSUPRT = .;*ADD IN A VAR FOR EMTSUPRT BECAUSE IT WAS MISSING FOR 2018-2021;

RUN;

/* RURAL FROM 2018 - 2023 IS _URBSTAT - NO RECODING NEEDED */


DATA BRFSS.B_2018; 
	SET BRFSS.vet_2018; 

/* Define arrays for old and new variables */
            array old_vars[19] NUM_SEQNO 	_LLCPWT  _STSTR  	_PSU  	_STATE		_AGEG5YR	sex1	_MRACE1		_HISPANC	GENHLTH		_RFHLTH		EDUCA	INCOME2		EMPLOY1		MARITAL		NUMADULT	EMTSUPRT _AGEG5YR _URBSTAT;
            array new_vars[19] B_SEQNO 		B_LLCPWT B_STSTR 	B_PSU 	B_STATE		B_AGEG5YR	B_sex	B_RACE	B_ETHNICITY	B_GENHLTH	B_RFHLTH	B_SDH_COLLEGE	B_SDH_INCOMEGT50K	B_SDH_EmployedFTPT	B_SDH_PARTNERED	B_SDH_QTYHOUSE_GT1	B_SDH_SOCSUPPORT B_AGEG20YR B_RURAL;
           /* Loop through each variable in the arrays */
            do i = 1 to 19;
                new_vars[i] = old_vars[i];
                /* Add any recoding logic here, e.g., */
               /*  AGE  */
                if old_vars[6] = 14 then new_vars[6] = .;
                
                /* sex - recode don't know and refuse to missing */
				if old_vars[7] = 7 then new_vars[7] = .;
        		if old_vars[7] = 9 then new_vars[7] = .;
       			
                /* HISPANC (** NEED TO RECODE MVP TO MATCH THIS)  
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
 
 				/* income  RECODE TO B_SDH_INCOMEGT50K*/								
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
    
  			/*EMTSUPRT */ 
   				if old_vars[17] = 1 OR old_vars[17] = 2 then new_vars[17] = 1;	*<--USUALLY OR ALWAYS GET SOCIAL AND EMOTIONAL SUPPORT NEEDED;
				if old_vars[17] = 3 OR old_vars[17] = 4 OR old_vars[17] = 5  then new_vars[17] = 0;  	
				if old_vars[17] = 7 OR old_vars[17] = 9  then new_vars[17] = .;  	           
    

				/* recode _AGEG5YR to match _AGEG20YR */
				if old_vars[18] >= 1 AND  old_vars[18] <= 5 then new_vars[18] = 1;
				if old_vars[18] >= 6 AND  old_vars[18] <= 9 then new_vars[18] = 2;
				if old_vars[18] >= 10 AND  old_vars[18] <= 12 then new_vars[18] = 3;
				if old_vars[18] = 13 then new_vars[18] = 4;
				if old_vars[18] = 14 then new_vars[18] = .; 
            end;
			B_YEAR = 2018;
            KEEP B_:;
        run;
        
RUN;

PROC FREQ DATA= brfss.b_2018; 
TABLES B_AGEG5YR B_RURAL B_SEX B_RACE B_ETHNICITY B_GENHLTH B_RFHLTH 
B_SDH_COLLEGE B_SDH_INCOMEGT50K B_SDH_EmployedFTPT B_SDH_PARTNERED B_SDH_QTYHOUSE_GT1  B_SDH_SOCSUPPORT; 
 RUN;
 
/* SEQNO MUST HAVE CHANGED FORMAT - ARRAYS NEED TO ALL BE SAME TYPE OF DATA
NEED TO ADD EMTSUPRT*/
DATA BRFSS.vet_2019;  SET BRFSS.vet_2019; 
	OLD_SEQNO = SEQNO;
	NUM_SEQNO=INPUT(SEQNO, 8.);
	SEQNO=NUM_SEQNO;
	EMTSUPRT = .;*ADD IN A VAR FOR EMTSUPRT BECAUSE IT WAS MISSING FOR 2018-2021;

RUN;


DATA BRFSS.B_2019; 
	SET BRFSS.vet_2019; 

/* Define arrays for old and new variables */
            array old_vars[19] NUM_SEQNO 	  _LLCPWT  _STSTR  _PSU  _STATE	_AGEG5YR	BIRTHSEX	_MRACE1	_HISPANC	GENHLTH	_RFHLTH	EDUCA	INCOME2	EMPLOY1	MARITAL	NUMADULT	EMTSUPRT _AGEG5YR _URBSTAT;
            array new_vars[19] B_SEQNO B_LLCPWT B_STSTR B_PSU B_STATE	B_AGEG5YR	B_SEX	B_RACE	B_ETHNICITY	B_GENHLTH	B_RFHLTH	B_SDH_COLLEGE	B_SDH_INCOMEGT50K	B_SDH_EmployedFTPT	B_SDH_PARTNERED	B_SDH_QTYHOUSE_GT1	B_SDH_SOCSUPPORT B_AGEG20YR B_RURAL;
           /* Loop through each variable in the arrays */
            do i = 1 to 19;
                new_vars[i] = old_vars[i];
                /* Add any recoding logic here, e.g., */
           		/*  AGE  */
                if old_vars[6] = 14 then new_vars[6] = .;
                
                /* sex - recode don't know and refuse to missing */
				if old_vars[7] = 7 then new_vars[7] = .;
        		if old_vars[7] = 9 then new_vars[7] = .;
 
 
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
       			if old_vars[8] = 3 then new_vars[8] = 0; /* AMERICAN INDIAN OR ALASKA NATIVE */
       			if old_vars[8] = 4 then new_vars[8] = 1; /* ASIAN */
       			if old_vars[8] = 5 then new_vars[8] = 3; /* NATIVE HAWAIIAN OR PACIFIC ISLANDER */	
       			if old_vars[8] = 6 then new_vars[8] = 4; /* OTHER */
       			if old_vars[8] = 7 then new_vars[8] = 7; /* MULTI */
       			if old_vars[8] = 77 then new_vars[8] = .; /* DON'T KNOW/NOT SURE --> BLANK */                
       			if old_vars[8] = 99 then new_vars[8] = .; /* REFUSED --> BLANK */  
       			
 				/* HISPANC (** NEED TO RECODE MVP TO MATCH THIS)  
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
 
 				/* income  RECODE TO B_SDH_INCOMEGT50K*/								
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
     
  			/*EMTSUPRT */ 
   				if old_vars[17] = 1 OR old_vars[17] = 2 then new_vars[17] = 1;	*<--USUALLY OR ALWAYS GET SOCIAL AND EMOTIONAL SUPPORT NEEDED;
				if old_vars[17] = 3 OR old_vars[17] = 4 OR old_vars[17] = 5  then new_vars[17] = 0;  	
				if old_vars[17] = 7 OR old_vars[17] = 9  then new_vars[17] = .;  	           


				/* recode _AGEG5YR to match _AGEG20YR */
				if old_vars[18] >= 1 AND  old_vars[18] <= 5 then new_vars[18] = 1;
				if old_vars[18] >= 6 AND  old_vars[18] <= 9 then new_vars[18] = 2;
				if old_vars[18] >= 10 AND  old_vars[18] <= 12 then new_vars[18] = 3;
				if old_vars[18] = 13 then new_vars[18] = 4;
				if old_vars[18] = 14 then new_vars[18] = .; 
            end;
			B_YEAR = 2019;
            KEEP B_:;
        run;
        
RUN;
PROC FREQ DATA= brfss.b_2019; 
TABLES B_AGEG5YR B_RURAL B_SEX B_RACE B_ETHNICITY B_GENHLTH B_RFHLTH 
B_SDH_COLLEGE B_SDH_INCOMEGT50K B_SDH_EmployedFTPT B_SDH_PARTNERED B_SDH_QTYHOUSE_GT1  B_SDH_SOCSUPPORT; 
 RUN;

/* SEQNO MUST HAVE CHANGED FORMAT - ARRAYS NEED TO ALL BE SAME TYPE OF DATA
NEED TO ADD EMTSUPRT*/
DATA BRFSS.vet_2020;  SET BRFSS.vet_2020; 
	OLD_SEQNO = SEQNO;
	NUM_SEQNO=INPUT(SEQNO, 8.);
	SEQNO=NUM_SEQNO;
	EMTSUPRT = .;

RUN;

DATA BRFSS.B_2020; 
	SET BRFSS.vet_2020; 

/* Define arrays for old and new variables */
            array old_vars[19] NUM_SEQNO 	  _LLCPWT  _STSTR  _PSU  _STATE	_AGEG5YR	sexvar	_MRACE1	_HISPANC	GENHLTH	_RFHLTH	EDUCA	INCOME2	EMPLOY1	MARITAL	NUMADULT	EMTSUPRT _AGEG5YR _URBSTAT;
            array new_vars[19] B_SEQNO B_LLCPWT B_STSTR B_PSU B_STATE	B_AGEG5YR	B_sex	B_RACE	B_ETHNICITY	B_GENHLTH	B_RFHLTH	B_SDH_COLLEGE	B_SDH_INCOMEGT50K	B_SDH_EmployedFTPT	B_SDH_PARTNERED	B_SDH_QTYHOUSE_GT1	B_SDH_SOCSUPPORT B_AGEG20YR B_RURAL;
           /* Loop through each variable in the arrays */
            do i = 1 to 19;
                new_vars[i] = old_vars[i];
                /* Add any recoding logic here, e.g., */
                 /*  AGE  */
                if old_vars[6] = 14 then new_vars[6] = .;
                
                /* sexvar -> B_sex - no changes*/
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
       			if old_vars[8] = 3 then new_vars[8] = 0; /* AMERICAN INDIAN OR ALASKA NATIVE */
       			if old_vars[8] = 4 then new_vars[8] = 1; /* ASIAN */
       			if old_vars[8] = 5 then new_vars[8] = 3; /* NATIVE HAWAIIAN OR PACIFIC ISLANDER */	
       			if old_vars[8] = 6 then new_vars[8] = 4; /* OTHER */
       			if old_vars[8] = 7 then new_vars[8] = 7; /* MULTI */
       			if old_vars[8] = 77 then new_vars[8] = .; /* DON'T KNOW/NOT SURE --> BLANK */                
       			if old_vars[8] = 99 then new_vars[8] = .; /* REFUSED --> BLANK */  
       			
       			/* HISPANC (** NEED TO RECODE MVP TO MATCH THIS)  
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
    
				/* income  RECODE TO B_SDH_INCOMEGT50K*/								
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
     
   			/*EMTSUPRT */ 
   				if old_vars[17] = 1 OR old_vars[17] = 2 then new_vars[17] = 1;	*<--USUALLY OR ALWAYS GET SOCIAL AND EMOTIONAL SUPPORT NEEDED;
				if old_vars[17] = 3 OR old_vars[17] = 4 OR old_vars[17] = 5  then new_vars[17] = 0;  	
				if old_vars[17] = 7 OR old_vars[17] = 9  then new_vars[17] = .;  	           
   

				/* recode _AGEG5YR to match _AGEG20YR */
				if old_vars[18] >= 1 AND  old_vars[18] <= 5 then new_vars[18] = 1;
				if old_vars[18] >= 6 AND  old_vars[18] <= 9 then new_vars[18] = 2;
				if old_vars[18] >= 10 AND  old_vars[18] <= 12 then new_vars[18] = 3;
				if old_vars[18] = 13 then new_vars[18] = 4;
				if old_vars[18] = 14 then new_vars[18] = .;            end;
			B_YEAR = 2020;
            KEEP B_:;
        run;
        
RUN;
PROC FREQ DATA= brfss.b_2020; 
TABLES B_AGEG5YR B_RURAL B_SEX B_RACE B_ETHNICITY B_GENHLTH B_RFHLTH 
B_SDH_COLLEGE B_SDH_INCOMEGT50K B_SDH_EmployedFTPT B_SDH_PARTNERED B_SDH_QTYHOUSE_GT1  B_SDH_SOCSUPPORT; 
 RUN;


/* SEQNO MUST HAVE CHANGED FORMAT - ARRAYS NEED TO ALL BE SAME TYPE OF DATA
NEED TO ADD EMTSUPRT*/
DATA BRFSS.vet_2021;  SET BRFSS.vet_2021; 
	OLD_SEQNO = SEQNO;
	NUM_SEQNO=INPUT(SEQNO, 8.);
	SEQNO=NUM_SEQNO;
	EMTSUPRT = .; *ADD IN A VAR FOR EMTSUPRT BECAUSE IT WAS MISSING FOR 2018-2021;

RUN;


DATA BRFSS.B_2021; 
	SET BRFSS.vet_2021; 

/* Define arrays for old and new variables */
            array old_vars[19] NUM_SEQNO 	  _LLCPWT  _STSTR  _PSU  _STATE	_AGEG5YR	sexvar	_MRACE1	_HISPANC	GENHLTH	_RFHLTH	EDUCA	INCOME3	EMPLOY1	MARITAL	NUMADULT	EMTSUPRT _AGEG5YR _URBSTAT;
            array new_vars[19] B_SEQNO B_LLCPWT B_STSTR B_PSU B_STATE	B_AGEG5YR	B_sex	B_RACE	B_ETHNICITY	B_GENHLTH	B_RFHLTH	B_SDH_COLLEGE	B_SDH_INCOMEGT50K	B_SDH_EmployedFTPT	B_SDH_PARTNERED	B_SDH_QTYHOUSE_GT1	B_SDH_SOCSUPPORT B_AGEG20YR B_RURAL;
           /* Loop through each variable in the arrays */
            do i = 1 to 19;
                new_vars[i] = old_vars[i];
                /* Add any recoding logic here, e.g., */
                 /*  AGE  */
                if old_vars[6] = 14 then new_vars[6] = .;
                
                /* sexvar -> B_sex - no changes*/
  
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
       			if old_vars[8] = 3 then new_vars[8] = 0; /* AMERICAN INDIAN OR ALASKA NATIVE */
       			if old_vars[8] = 4 then new_vars[8] = 1; /* ASIAN */
       			if old_vars[8] = 5 then new_vars[8] = 3; /* NATIVE HAWAIIAN OR PACIFIC ISLANDER */	
       			if old_vars[8] = 6 then new_vars[8] = 4; /* OTHER */
       			if old_vars[8] = 7 then new_vars[8] = 7; /* MULTI */
       			if old_vars[8] = 77 then new_vars[8] = .; /* DON'T KNOW/NOT SURE --> BLANK */                
       			if old_vars[8] = 99 then new_vars[8] = .; /* REFUSED --> BLANK */  
       			
                /* HISPANC (** NEED TO RECODE MVP TO MATCH THIS)  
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
    
				/* income  RECODE TO B_SDH_INCOMEGT50K (SLIGHTLY DIFFERENT FOR 2021-2023*/								
				if old_vars[13] = 1 then new_vars[13] = 0;	
				if old_vars[13] = 2 then new_vars[13] = 0;	
				if old_vars[13] = 3 then new_vars[13] = 0;	
				if old_vars[13] = 4 then new_vars[13] = 0;	
				if old_vars[13] = 5 then new_vars[13] = 0;	
				if old_vars[13] = 6 then new_vars[13] = 0;	*<--- THRESHOLD IN MVP FOR GT50K;
				if old_vars[13] = 7 then new_vars[13] = 1;
				if old_vars[13] = 8 then new_vars[13] = 1;
				if old_vars[13] = 9 then new_vars[13] = 1;
				if old_vars[13] = 10 then new_vars[13] = 1;
				if old_vars[13] = 11 then new_vars[13] = 1;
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
     
   			/*EMTSUPRT */ 
   				if old_vars[17] = 1 OR old_vars[17] = 2 then new_vars[17] = 1;	*<--USUALLY OR ALWAYS GET SOCIAL AND EMOTIONAL SUPPORT NEEDED;
				if old_vars[17] = 3 OR old_vars[17] = 4 OR old_vars[17] = 5  then new_vars[17] = 0;  	
				if old_vars[17] = 7 OR old_vars[17] = 9  then new_vars[17] = .;  	           


				/* recode _AGEG5YR to match _AGEG20YR */
				if old_vars[18] >= 1 AND  old_vars[18] <= 5 then new_vars[18] = 1;
				if old_vars[18] >= 6 AND  old_vars[18] <= 9 then new_vars[18] = 2;
				if old_vars[18] >= 10 AND  old_vars[18] <= 12 then new_vars[18] = 3;
				if old_vars[18] = 13 then new_vars[18] = 4;
				if old_vars[18] = 14 then new_vars[18] = .;            end;
			B_YEAR = 2021;
            KEEP B_:;
        run;
        
RUN;
PROC FREQ DATA= brfss.b_2021; 
TABLES B_AGEG5YR B_RURAL B_SEX B_RACE B_ETHNICITY B_GENHLTH B_RFHLTH 
B_SDH_COLLEGE B_SDH_INCOMEGT50K B_SDH_EmployedFTPT B_SDH_PARTNERED B_SDH_QTYHOUSE_GT1  B_SDH_SOCSUPPORT; 
 RUN;


/* SEQNO MUST HAVE CHANGED FORMAT - ARRAYS NEED TO ALL BE SAME TYPE OF DATA*/
DATA BRFSS.vet_2022;  SET BRFSS.vet_2022; 
	OLD_SEQNO = SEQNO;
	NUM_SEQNO=INPUT(SEQNO, 8.);
	SEQNO=NUM_SEQNO;

RUN;

DATA BRFSS.B_2022; 
	SET BRFSS.vet_2022; 

/* Define arrays for old and new variables */
            array old_vars[19] NUM_SEQNO 	  _LLCPWT  _STSTR  _PSU  _STATE	_AGEG5YR	sexvar	_MRACE2	_HISPANC	GENHLTH	_RFHLTH	EDUCA	INCOME3	EMPLOY1	MARITAL	NUMADULT	EMTSUPRT _AGEG5YR _URBSTAT;
            array new_vars[19] B_SEQNO B_LLCPWT B_STSTR B_PSU B_STATE	B_AGEG5YR	B_sex	B_RACE	B_ETHNICITY	B_GENHLTH	B_RFHLTH	B_SDH_COLLEGE	B_SDH_INCOMEGT50K	B_SDH_EmployedFTPT	B_SDH_PARTNERED	B_SDH_QTYHOUSE_GT1	B_SDH_SOCSUPPORT B_AGEG20YR B_RURAL;
           /* Loop through each variable in the arrays */
            do i = 1 to 19;
                new_vars[i] = old_vars[i];
                /* Add any recoding logic here, e.g., */
                /*  AGE  */
                if old_vars[6] = 14 then new_vars[6] = .;
                
                /* sexvar -> B_sex - no changes*/
   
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
       			if old_vars[8] = 3 then new_vars[8] = 0; /* AMERICAN INDIAN OR ALASKA NATIVE */
       			if old_vars[8] = 4 then new_vars[8] = 1; /* ASIAN */
       			if old_vars[8] = 5 then new_vars[8] = 3; /* NATIVE HAWAIIAN OR PACIFIC ISLANDER */	
       			if old_vars[8] = 6 then new_vars[8] = 4; /* OTHER */
       			if old_vars[8] = 88 then new_vars[8] = .; /* NO CHOICE GIVEN */
       			if old_vars[8] = 77 then new_vars[8] = .; /* DON'T KNOW/NOT SURE --> BLANK */                
       			if old_vars[8] = 99 then new_vars[8] = .; /* REFUSED --> BLANK */  
   
                 /* HISPANC (** NEED TO RECODE MVP TO MATCH THIS)  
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
 
 				/* income  RECODE TO B_SDH_INCOMEGT50K (SLIGHTLY DIFFERENT FOR 2021-2023*/								
				if old_vars[13] = 1 then new_vars[13] = 0;	
				if old_vars[13] = 2 then new_vars[13] = 0;	
				if old_vars[13] = 3 then new_vars[13] = 0;	
				if old_vars[13] = 4 then new_vars[13] = 0;	
				if old_vars[13] = 5 then new_vars[13] = 0;	
				if old_vars[13] = 6 then new_vars[13] = 0;	*<--- THRESHOLD IN MVP FOR GT50K;
				if old_vars[13] = 7 then new_vars[13] = 1;
				if old_vars[13] = 8 then new_vars[13] = 1;
				if old_vars[13] = 9 then new_vars[13] = 1;
				if old_vars[13] = 10 then new_vars[13] = 1;
				if old_vars[13] = 11 then new_vars[13] = 1;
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
     
   			/*EMTSUPRT */ 
   				if old_vars[17] = 1 OR old_vars[17] = 2 then new_vars[17] = 1;	*<--USUALLY OR ALWAYS GET SOCIAL AND EMOTIONAL SUPPORT NEEDED;
				if old_vars[17] = 3 OR old_vars[17] = 4 OR old_vars[17] = 5  then new_vars[17] = 0;  	
				if old_vars[17] = 7 OR old_vars[17] = 9  then new_vars[17] = .;  	           
         		

				/* recode _AGEG5YR to match _AGEG20YR */
				if old_vars[18] >= 1 AND  old_vars[18] <= 5 then new_vars[18] = 1;
				if old_vars[18] >= 6 AND  old_vars[18] <= 9 then new_vars[18] = 2;
				if old_vars[18] >= 10 AND  old_vars[18] <= 12 then new_vars[18] = 3;
				if old_vars[18] = 13 then new_vars[18] = 4;
				if old_vars[18] = 14 then new_vars[18] = .;            end;
			B_YEAR = 2022;
            KEEP B_:;
        run;
        
RUN;

PROC FREQ DATA= brfss.b_2022; 
TABLES B_AGEG5YR B_RURAL B_SEX B_RACE B_ETHNICITY B_GENHLTH B_RFHLTH 
B_SDH_COLLEGE B_SDH_INCOMEGT50K B_SDH_EmployedFTPT B_SDH_PARTNERED B_SDH_QTYHOUSE_GT1  B_SDH_SOCSUPPORT; 
 RUN;

DATA BRFSS.vet_2023;  SET BRFSS.vet_2023; 
	OLD_SEQNO = SEQNO;
	NUM_SEQNO=INPUT(SEQNO, 8.);
	SEQNO=NUM_SEQNO;

RUN;

DATA BRFSS.B_2023; 
	SET BRFSS.vet_2023; 

/* Define arrays for old and new variables */
            array old_vars[19] NUM_SEQNO 	  _LLCPWT  _STSTR  _PSU  _STATE	_AGEG5YR	sexvar	_MRACE1	_HISPANC	GENHLTH	_RFHLTH	EDUCA	INCOME3	EMPLOY1	MARITAL	NUMADULT	EMTSUPRT _AGEG5YR _URBSTAT;
            array new_vars[19] B_SEQNO B_LLCPWT B_STSTR B_PSU B_STATE	B_AGEG5YR	B_sex	B_RACE	B_ETHNICITY	B_GENHLTH	B_RFHLTH	B_SDH_COLLEGE	B_SDH_INCOMEGT50K	B_SDH_EmployedFTPT	B_SDH_PARTNERED	B_SDH_QTYHOUSE_GT1	B_SDH_SOCSUPPORT B_AGEG20YR B_RURAL;
           /* Loop through each variable in the arrays */
            do i = 1 to 19;
                new_vars[i] = old_vars[i];
                /* Add any recoding logic here, e.g., */
                /*  AGE  */
                if old_vars[6] = 14 then new_vars[6] = .;
                
                /* sexvar -> B_sex - no changes*/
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
       			if old_vars[8] = 3 then new_vars[8] = 0; /* AMERICAN INDIAN OR ALASKA NATIVE */
       			if old_vars[8] = 4 then new_vars[8] = 1; /* ASIAN */
       			if old_vars[8] = 5 then new_vars[8] = 3; /* NATIVE HAWAIIAN OR PACIFIC ISLANDER */	
       			if old_vars[8] = 6 then new_vars[8] = 4; /* OTHER */
       			if old_vars[8] = 7 then new_vars[8] = 7; /* MULTI */
       			if old_vars[8] = 77 then new_vars[8] = .; /* DON'T KNOW/NOT SURE --> BLANK */                
       			if old_vars[8] = 99 then new_vars[8] = .; /* REFUSED --> BLANK */       
       			
 				/* HISPANC (** NEED TO RECODE MVP TO MATCH THIS)  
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
    
 				/* income  RECODE TO B_SDH_INCOMEGT50K (SLIGHTLY DIFFERENT FOR 2021-2023*/								
				if old_vars[13] = 1 then new_vars[13] = 0;	
				if old_vars[13] = 2 then new_vars[13] = 0;	
				if old_vars[13] = 3 then new_vars[13] = 0;	
				if old_vars[13] = 4 then new_vars[13] = 0;	
				if old_vars[13] = 5 then new_vars[13] = 0;	
				if old_vars[13] = 6 then new_vars[13] = 0;	*<--- THRESHOLD IN MVP FOR GT50K;
				if old_vars[13] = 7 then new_vars[13] = 1;
				if old_vars[13] = 8 then new_vars[13] = 1;
				if old_vars[13] = 9 then new_vars[13] = 1;
				if old_vars[13] = 10 then new_vars[13] = 1;
				if old_vars[13] = 11 then new_vars[13] = 1;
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
     
   			/*EMTSUPRT */ 
   				if old_vars[17] = 1 OR old_vars[17] = 2 then new_vars[17] = 1;	*<--USUALLY OR ALWAYS GET SOCIAL AND EMOTIONAL SUPPORT NEEDED;
				if old_vars[17] = 3 OR old_vars[17] = 4 OR old_vars[17] = 5  then new_vars[17] = 0;  	
				if old_vars[17] = 7 OR old_vars[17] = 9  then new_vars[17] = .;  	           
       

				/* recode _AGEG5YR to match _AGEG20YR */
				if old_vars[18] >= 1 AND  old_vars[18] <= 5 then new_vars[18] = 1;
				if old_vars[18] >= 6 AND  old_vars[18] <= 9 then new_vars[18] = 2;
				if old_vars[18] >= 10 AND  old_vars[18] <= 12 then new_vars[18] = 3;
				if old_vars[18] = 13 then new_vars[18] = 4;
				if old_vars[18] = 14 then new_vars[18] = .;
            end;
			B_YEAR = 2023;
            KEEP B_:;
        run;
        
RUN;

PROC FREQ DATA= brfss.b_2023; 
TABLES B_AGEG5YR B_RURAL B_SEX B_RACE B_ETHNICITY B_GENHLTH B_RFHLTH 
B_SDH_COLLEGE B_SDH_INCOMEGT50K B_SDH_EmployedFTPT B_SDH_PARTNERED B_SDH_QTYHOUSE_GT1  B_SDH_SOCSUPPORT; 
 RUN;


PROC FREQ DATA= brfss.b_2011; TABLE B_AGEG20YR; RUN;
PROC FREQ DATA= brfss.b_2012; TABLE B_AGEG20YR; RUN;
PROC FREQ DATA= brfss.b_2013; TABLE B_AGEG20YR; RUN;
PROC FREQ DATA= brfss.b_2014; TABLE B_AGEG20YR; RUN;
PROC FREQ DATA= brfss.b_2015; TABLE B_AGEG20YR; RUN;
PROC FREQ DATA= brfss.b_2016; TABLE B_AGEG20YR; RUN;
PROC FREQ DATA= brfss.b_2017; TABLE B_AGEG20YR; RUN;
PROC FREQ DATA= brfss.b_2018; TABLE B_AGEG20YR; RUN;
PROC FREQ DATA= brfss.b_2019; TABLE B_AGEG20YR; RUN;
PROC FREQ DATA= brfss.b_2020; TABLE B_AGEG20YR; RUN;
PROC FREQ DATA= brfss.b_2021; TABLE B_AGEG20YR; RUN;
PROC FREQ DATA= brfss.b_2022; TABLE B_AGEG20YR; RUN;
PROC FREQ DATA= brfss.b_2023; TABLE B_AGEG20YR; RUN;


DATA BRFSS.B_11_23; 
SET BRFSS.B_2011 BRFSS.B_2012 BRFSS.B_2013 BRFSS.B_2014 BRFSS.B_2015 BRFSS.B_2016 BRFSS.B_2017 
	BRFSS.B_2018 BRFSS.B_2019 BRFSS.B_2020 BRFSS.B_2021 BRFSS.B_2022 BRFSS.B_2023 ;

/* ADJUST WEIGHT VARIABLE - DIVIDE BY NUMBER OF DATA SETS BEING COMBINED*/
B_LLCPWT_11_23 =.;
B_LLCPWT_11_23 = B_LLCPWT / 13 ;
RUN;


PROC FREQ DATA= brfss.B_11_23; 
TABLES B_AGEG5YR B_AGEG20YR B_SEX B_RACE B_ETHNICITY B_GENHLTH B_RFHLTH 
B_SDH_COLLEGE B_SDH_INCOMEGT50K B_SDH_EmployedFTPT B_SDH_PARTNERED B_SDH_QTYHOUSE_GT1  B_SDH_SOCSUPPORT; 
 RUN;
 
DATA BRFSS.B_11_23; 
	SET  BRFSS.B_11_23; 

IF B_RACE = 7 THEN B_RACE=.;
IF B_RACE = 77 THEN B_RACE=.;
IF B_RACE = 99 THEN B_RACE=.;

IF B_RFHLTH = 2 THEN B_RFHLTH=0;

IF B_SEX = 2 THEN B_SEX=0;
RUN;

/*  DAVID SAYS OK TO DIVIDE BY 13 FOR WEIGHT CALC
NOTE: There were 64594 observations read from the data set BRFSS.B_2011.
NOTE: There were 59870 observations read from the data set BRFSS.B_2012.
NOTE: There were 61505 observations read from the data set BRFSS.B_2013.
NOTE: There were 62120 observations read from the data set BRFSS.B_2014.
NOTE: There were 57842 observations read from the data set BRFSS.B_2015.
NOTE: There were 63919 observations read from the data set BRFSS.B_2016.
NOTE: There were 57868 observations read from the data set BRFSS.B_2017.
NOTE: There were 56054 observations read from the data set BRFSS.B_2018.
NOTE: There were 53230 observations read from the data set BRFSS.B_2019.
NOTE: There were 48221 observations read from the data set BRFSS.B_2020.
NOTE: There were 52518 observations read from the data set BRFSS.B_2021.
NOTE: There were 53211 observations read from the data set BRFSS.B_2022.
NOTE: There were 51008 observations read from the data set BRFSS.B_2023.
NOTE: The data set BRFSS.B_11_23 has 741960 observations and 20 variables.
 */

/*
B_SEQNO B_LLCPWT B_STSTR B_PSU B_STATE	
B_AGEG5YR	B_sex	B_RACE	B_ETHNICITY	
B_GENHLTH	B_RFHLTH	
B_SDH_COLLEGE	B_SDH_INCOMEGT50K	B_SDH_EmployedFTPT	B_SDH_PARTNERED	B_SDH_QTYHOUSE_GT1	B_SDH_SOCSUPPORT;
*/
           
/* CREATE FORMATS FOR EACH VARIABLE */

DATA BRFSS.B_11_23_FMT; SET BRFSS.B_11_23;
		FORMAT B_AGEG5YR AGE_FMT.;
		FORMAT B_AGEG20YR  AGE20_FMT.;
		FORMAT B_SEX SEX_FMT.;
		FORMAT B_RACE RACE_FMT.;
		FORMAT B_ETHNICITY ETHNICITY_FMT.;
		FORMAT B_GENHLTH GENHLTH_FMT.; 
		FORMAT B_RFHLTH RC_GENHLTH_FMT.;
		FORMAT B_SDH_COLLEGE SDH_COLLEGE_FMT.;
		FORMAT B_SDH_INCOMEGT50K SDH_INCOMEGT50K_FMT.;
		FORMAT B_SDH_EmployedFTPT SDH_EmployedFTPT_FMT.;
		FORMAT B_SDH_PARTNERED SDH_PARTNERED_FMT.;
		FORMAT B_SDH_QTYHOUSE_GT1 SDH_QTYHOUSE_GT1_FMT.;
		FORMAT B_SDH_SOCSUPPORT SDH_SOCSUPPORT_FMT.;

RUN;

/* fix 9's to missing in the 2011 data set */
/* 
DATA BRFSS.B_11_23_FMT; SET BRFSS.B_11_23_FMT; 
IF B_SDH_COLLEGE=9 then B_SDH_COLLEGE=.;
RUN;
*/
/* RAW FREQUENCIES */

	TITLE " RAW Descriptives for  BRFSS categorical variables";

	PROC FREQ data=BRFSS.B_11_23_FMT ;
		tables B_RFHLTH B_AGEG5YR B_AGEG20YR B_SEX B_RACE B_ETHNICITY 
		B_SDH_COLLEGE B_SDH_INCOMEGT50K B_SDH_EmployedFTPT B_SDH_PARTNERED B_SDH_QTYHOUSE_GT1  B_SDH_SOCSUPPORT ;
	RUN;

	TITLE " RAW Descriptives for BRFSS categorical variables by General Health";

	PROC FREQ data=BRFSS.B_11_23_FMT  ;
		tables B_RFHLTH * (B_AGEG5YR B_AGEG20YR B_SEX B_RACE B_ETHNICITY 
		B_SDH_COLLEGE B_SDH_INCOMEGT50K B_SDH_EmployedFTPT B_SDH_PARTNERED B_SDH_QTYHOUSE_GT1  B_SDH_SOCSUPPORT) ;
	RUN;


TITLE " RAW Descriptives for BRFSS categorical variables";

	PROC FREQ data=BRFSS.B_11_23_FMT ;
		tables B_RFHLTH B_AGEG5YR B_AGEG20YR B_SEX B_RACE B_ETHNICITY 
		B_SDH_COLLEGE B_SDH_INCOMEGT50K B_SDH_EmployedFTPT B_SDH_PARTNERED B_SDH_QTYHOUSE_GT1  B_SDH_SOCSUPPORT ;
	RUN;


	
	TITLE " Descriptives for  categorical variables";

	PROC SURVEYFREQ data=BRFSS.B_11_23_FMT VARHEADER=label ;
		tables B_RFHLTH B_AGEG5YR B_AGEG20YR B_SEX B_RACE B_ETHNICITY 
		B_SDH_COLLEGE B_SDH_INCOMEGT50K B_SDH_EmployedFTPT B_SDH_PARTNERED B_SDH_QTYHOUSE_GT1  B_SDH_SOCSUPPORT / row col cl clwt;
		strata B_STSTR; 
		cluster B_PSU;
		weight B_LLCPWT_11_23;
	RUN;

	TITLE " Descriptives for  categorical variables by General Health";

	PROC SURVEYFREQ data=BRFSS.B_11_23_FMT VARHEADER=label ;
		tables B_RFHLTH * (B_AGEG5YR B_AGEG20YR B_SEX B_RACE B_ETHNICITY 
		B_SDH_COLLEGE B_SDH_INCOMEGT50K B_SDH_EmployedFTPT B_SDH_PARTNERED B_SDH_QTYHOUSE_GT1  B_SDH_SOCSUPPORT) / row col cl clwt;
		strata B_STSTR; 
		cluster B_PSU;
		weight B_LLCPWT_11_23;
	RUN;


TITLE " Descriptives for  categorical variables";

	PROC SURVEYFREQ data=BRFSS.B_11_23_FMT VARHEADER=label ;
		tables B_RFHLTH B_AGEG5YR B_AGEG20YR B_SEX B_RACE B_ETHNICITY 
		B_SDH_COLLEGE B_SDH_INCOMEGT50K B_SDH_EmployedFTPT B_SDH_PARTNERED B_SDH_QTYHOUSE_GT1  B_SDH_SOCSUPPORT / row col cl clwt;
		strata B_STSTR; 
		cluster B_PSU;
		weight B_LLCPWT_11_23;
	RUN;


/* look at SDH variables overall 
then for each group of survey completers * M_AGEG20YR;*/

%let curpath=. PUT YOUR PATH HERE;
%include "PUT PATH TO MAYOTABLE HERE"; 
libname curdir "&curpath."; 



%let BRFSS_SDH_VARS = 
B_SEX
B_RACE
B_ETHNICITY
B_GENHLTH
B_RFHLTH
B_SDH_COLLEGE
B_SDH_EmployedFTPT
B_SDH_INCOMEGT50K
B_SDH_PARTNERED
B_SDH_QTYHOUSE_GT1
B_SDH_SOCSUPPORT
;
run;

%table(dsn=BRFSS.B_11_23_FMT, by= B_AGEG20YR, total=y, 	 
var=&BRFSS_SDH_VARS.,page=portrait,pvalues=y, labelwd =30,labelwrap=y,
type = 	2  2 2	2	2	2	2	2	2	2	2,	
CSTATS=  n nmiss mean sd median quartiles range,
space=1,pfoot=y,
ttitle1='Table 1 BRFSS Cohort demographics and Social Drivers (Yes/No)',
outdoc=&curpath./Table 1 BRFSS Cohort demographics and Social Drivers);

























