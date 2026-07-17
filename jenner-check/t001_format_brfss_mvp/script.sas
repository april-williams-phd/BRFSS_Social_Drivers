/* Adapted from FORMAT_BRFSS_MVP.sas (april-williams-phd/BRFSS_Social_Drivers)
   Original: LIBNAME BRFSS "PUT YOUR BRFSS PATH HERE";
   Adapted: point BRFSS at the WORK library so PROC FORMAT can build the
   catalog without an external path. All VALUE statements below are
   byte-identical to the source file. */

LIBNAME BRFSS (WORK);

/* CREATE FORMATS FOR EACH VARIABLE USED IN THE BRFSS_MVP PROJECT */

PROC FORMAT LIBRARY=BRFSS;

*STATE;
	VALUE STATE_FMT
		1 = 'Alabama'
		2 = 'Alaska'
		4 = 'Arizona'
		5 = 'Arkansas'
		6 = 'California'
		8 = 'Colorado'
		9 = 'Connecticut'
		10 = 'Delaware'
		11 = 'District of Columbia'
		12 = 'Florida'
		13 = 'Georgia'
		15 = 'Hawaii'
		16 = 'Idaho'
		17 = 'Illinois'
		18 = 'Indiana'
		19 = 'Iowa'
		20 = 'Kansas'
		21 = 'Kentucky'
		22 = 'Louisiana'
		23 = 'Maine'
		24 = 'Maryland'
		25 = 'Massachusetts'
		26 = 'Michigan'
		27 = 'Minnesota'
		28 = 'Mississippi'
		29 = 'Missouri'
		30 = 'Montana'
		31 = 'Nebraska'
		32 = 'Nevada'
		33 = 'New Hampshire'
		34 = 'New Jersey'
		35 = 'New Mexico'
		36 = 'New York'
		37 = 'North Carolina'
		38 = 'North Dakota'
		39 = 'Ohio'
		40 = 'Oklahoma'
		41 = 'Oregon'
		42 = 'Pennsylvania'
		44 = 'Rhode Island'
		45 = 'South Carolina'
		46 = 'South Dakota'
		47 = 'Tennessee'
		48 = 'Texas'
		49 = 'Utah'
		50 = 'Vermont'
		51 = 'Virginia'
		53 = 'Washington'
		54 = 'West Virginia'
		55 = 'Wisconsin'
		56 = 'Wyoming'
		72 = 'Puerto Rico'
		90 = 'Island Areas & Foreign';


* RURAL;
	VALUE RURAL_FMT
		1='URBAN'
		2='RURAL';

/* USED IN THE SDH_URBAN VARIABLE */
* URBAN-RURAL 1-0;
	VALUE URBAN_FMT
		1='URBAN'
		0='RURAL';

*AGEG5YR;
	VALUE AGE_FMT
		1 = '18 to 24'
		2 = '25 to 29'
		3 = '30 to 34'
		4 = '35 to 39'
		5 = '40 to 44'
		6 = '45 to 49'
		7 = '50 to 54'
		8 = '55 to 59'
		9 = '60 to 64'
		10 = '65 to 69'
		11 = '70 to 74'
		12 = '75 to 79'
		13 = '80 or older';

		VALUE AGE20_FMT
		1 = '18 to 44'
		2 = '45 to 64'
		3 = '65 to 84'
		4 = '85 OR OLDER';

*sex;
	VALUE SEX_FMT
		1 = 'Male'
		0 = 'Female';

*RACE;
	VALUE RACE_FMT
		0 = 'American Indian or Alaska Native'
       		1 = 'Asian'
       		2 = 'Black'
       		3 = 'Native Hawaiian or Pacific Islander'
       		4 = 'Other'
       		/*5 = 'Unknown' */
       		6 = 'White'; * D ;


*ETHNICITY;
	VALUE ETHNICITY_FMT
		1 = 'Hispanic/Latino'
       		0 = 'Not Hispanic/Latino';

*GENHLTH;
	VALUE GENHLTH_FMT
		1 = 'Excellent'
		2 = 'Very Good'
		3 = 'Good'
		4 = 'Fair'
		5 = 'Poor';

*RFHLTH;
	VALUE RC_GENHLTH_FMT
		0 = 'Fair or Poor Health'
		1 = 'Good or better health';


*SDH_COLLEGE;
	VALUE SDH_COLLEGE_FMT
		0 = 'No college'
		1 = 'Some college or technical school / College Graduate';

*SDH_INCOMEGT50K;
	VALUE SDH_INCOMEGT50K_FMT
		0 = 'Household Annual Income < $50K'
		1 = 'Household Annual Income >= $50K';

*SDH_EmployedFTPT;
	VALUE SDH_EmployedFTPT_FMT
		0 = 'No employment'
		1 = 'Employed Full-time or Part-time';

*SDH_PARTNERED;
	VALUE SDH_PARTNERED_FMT
		0 = 'No partner'
		1 = 'Married or partnered';

*SDH_QTYHOUSE_GT1;
	VALUE SDH_QTYHOUSE_GT1_FMT
		0 = 'Lives Alone'
		1 = 'Lives with other adult(s)';

*SDH_SOCSUPPORT;
	VALUE SDH_SOCSUPPORT_FMT
		0 = 'Does not have social and emotional support usually'
		1 = 'Has social and emotional support usually/always';

RUN;

/* Bundle addition (not in source file): a small sample of respondent-shaped
   rows, run through the formats just defined, so the catalog is actually
   exercised end to end -- mirrors how CODE_2011_23_BRFSS_SDH.sas applies
   these same formats to BRFSS.B_11_23_FMT via a FORMAT statement. */
options fmtsearch=(BRFSS);

data work.sample_resp;
	length state_num sex race ethnicity genhlth rfhlth 8;
	input state_num sex race ethnicity genhlth rfhlth ageg5yr sdh_college sdh_income sdh_employ sdh_partner sdh_house sdh_social;
	datalines;
6 1 6 0 2 1 5 1 1 1 1 1 1
6 0 2 1 3 1 8 0 0 0 0 0 0
48 1 1 0 1 1 3 1 1 1 1 1 1
48 0 6 0 4 0 11 0 0 0 0 1 0
36 1 0 0 2 1 6 1 1 1 1 0 1
36 0 3 0 5 0 13 0 0 0 1 1 0
12 1 4 1 1 1 2 1 1 1 0 1 1
12 0 6 0 3 1 9 1 0 1 1 1 1
;
run;

proc format library=BRFSS cntlout=work.fmtcat;
run;

title "BRFSS_MVP formats applied to sample respondent rows";
proc freq data=work.sample_resp;
	format sex SEX_FMT. race RACE_FMT. ethnicity ETHNICITY_FMT.
	       genhlth GENHLTH_FMT. rfhlth RC_GENHLTH_FMT. ageg5yr AGE_FMT.
	       sdh_college SDH_COLLEGE_FMT. sdh_income SDH_INCOMEGT50K_FMT.
	       sdh_employ SDH_EmployedFTPT_FMT. sdh_partner SDH_PARTNERED_FMT.
	       sdh_house SDH_QTYHOUSE_GT1_FMT. sdh_social SDH_SOCSUPPORT_FMT.;
	tables sex race ethnicity genhlth rfhlth ageg5yr
	       sdh_college sdh_income sdh_employ sdh_partner sdh_house sdh_social;
run;
