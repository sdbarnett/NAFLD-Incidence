/* Derived from "Final Incidence RT NAFLD.sas" (sdbarnett/NAFLD-Incidence),
   the multivariable PROC PHREG call (original lines 584-587) -- a Cox
   proportional-hazards model of time to HCC (hepatocellular carcinoma)
   with CLASS-variable reference levels driven by user formats, plus
   HAZARDRATIO statements for the two continuous covariates. In the
   original this runs against dataset b9, the fully derived analysis
   cohort built off a restricted-access longitudinal claims extract
   (~570 lines upstream of this point). Here b9 is a 60-row fully
   synthetic cohort carrying just the columns the model reads: hcc_timeyrs
   (time), hcc (event), age, sex1, charlson, cc, dm_uncomplicated, and
   nafld_indexyear_cat. The PROC PHREG CLASS/MODEL/HAZARDRATIO statements
   below are the author's own model specification, unmodified. */

proc format;
  value sexfmt 1='Male' 2='Female';
  value yesnofmt 1='Yes' .,0=' No';
run;

data b9;
  length nafld_indexyear_cat $14;
  input PATID $ hcc_timeyrs age sex1 charlson cc dm_uncomplicated hcc nafld_indexyear_cat $14.;
  format sex1 sexfmt. cc dm_uncomplicated yesnofmt.;
  datalines;
P0001 6.20 54 1 1 0 0 0 1. 2006-2010
P0002 3.85 61 2 2 1 0 1 1. 2006-2010
P0003 8.10 47 1 0 0 0 0 2. 2011-2015
P0004 2.44 66 2 3 1 1 0 2. 2011-2015
P0005 9.02 39 1 1 0 0 0 3. 2016-2021
P0006 5.55 58 2 0 0 0 0 1. 2006-2010
P0007 1.29 71 1 4 1 1 1 2. 2011-2015
P0008 7.77 44 2 1 0 0 0 3. 2016-2021
P0009 4.63 52 1 2 1 0 0 1. 2006-2010
P0010 6.98 60 2 0 0 0 0 2. 2011-2015
P0011 3.31 68 1 3 1 1 1 1. 2006-2010
P0012 8.85 49 2 1 0 0 0 3. 2016-2021
P0013 2.07 57 1 0 0 0 0 2. 2011-2015
P0014 5.90 63 2 2 1 0 0 1. 2006-2010
P0015 9.44 41 1 1 0 0 0 3. 2016-2021
P0016 1.85 55 2 0 0 0 1 2. 2011-2015
P0017 7.20 70 1 3 1 1 0 1. 2006-2010
P0018 4.02 46 2 1 0 0 0 3. 2016-2021
P0019 6.66 59 1 2 1 0 0 2. 2011-2015
P0020 3.14 64 2 0 0 0 0 1. 2006-2010
P0021 8.40 50 1 1 0 0 0 3. 2016-2021
P0022 2.90 67 2 4 1 1 1 1. 2006-2010
P0023 5.33 43 1 0 0 0 0 2. 2011-2015
P0024 9.77 56 2 1 0 0 0 3. 2016-2021
P0025 1.62 62 1 2 1 0 0 1. 2006-2010
P0026 6.48 48 2 0 0 0 0 2. 2011-2015
P0027 3.95 69 1 3 1 1 0 1. 2006-2010
P0028 7.60 45 2 1 0 0 0 3. 2016-2021
P0029 4.28 53 1 0 0 0 0 2. 2011-2015
P0030 8.15 65 2 2 1 0 1 1. 2006-2010
P0031 2.53 40 1 1 0 0 0 3. 2016-2021
P0032 6.02 72 2 0 0 0 0 1. 2006-2010
P0033 9.18 51 1 3 1 1 0 2. 2011-2015
P0034 1.40 58 2 1 0 0 0 3. 2016-2021
P0035 5.75 47 1 2 1 0 0 1. 2006-2010
P0036 3.60 61 2 0 0 0 0 2. 2011-2015
P0037 7.95 42 1 1 0 0 0 3. 2016-2021
P0038 2.22 66 2 4 1 1 1 1. 2006-2010
P0039 8.70 55 1 0 0 0 0 2. 2011-2015
P0040 4.85 49 2 1 0 0 0 3. 2016-2021
P0041 6.33 63 1 2 1 0 0 1. 2006-2010
P0042 1.98 71 2 3 1 1 0 2. 2011-2015
P0043 9.05 44 1 1 0 0 0 3. 2016-2021
P0044 3.47 57 2 0 0 0 0 1. 2006-2010
P0045 7.11 68 1 2 1 0 1 2. 2011-2015
P0046 5.29 39 2 1 0 0 0 3. 2016-2021
P0047 2.85 60 1 0 0 0 0 1. 2006-2010
P0048 8.62 46 2 3 1 1 0 2. 2011-2015
P0049 4.03 52 1 1 0 0 0 3. 2016-2021
P0050 6.77 64 2 0 0 0 0 1. 2006-2010
P0051 1.55 70 1 2 1 0 1 2. 2011-2015
P0052 9.30 41 2 1 0 0 0 3. 2016-2021
P0053 3.88 59 1 0 0 0 0 1. 2006-2010
P0054 7.44 67 2 4 1 1 0 2. 2011-2015
P0055 5.06 50 1 1 0 0 0 3. 2016-2021
P0056 2.71 43 2 0 0 0 0 1. 2006-2010
P0057 8.90 62 1 2 1 0 0 2. 2011-2015
P0058 4.35 56 2 1 0 0 0 3. 2016-2021
P0059 6.19 48 1 0 0 0 0 1. 2006-2010
P0060 3.02 65 2 3 1 1 1 2. 2011-2015
;
run;

proc phreg data=b9;
   class sex1 (ref='Female') dm_uncomplicated (ref='No') NAFLD_Indexyear_cat (ref='1. 2006-2010') cc (ref='No');
   model hcc_timeyrs*hcc(0)= age sex1 charlson cc dm_uncomplicated nafld_indexyear_cat /rl;
   hazardratio age/ units=1; hazardratio charlson/ units=1; run;
