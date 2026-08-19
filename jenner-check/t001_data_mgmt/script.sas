/* Derived from "Final Incidence RT NAFLD.sas" (sdbarnett/NAFLD-Incidence).
   Original line 15-17 imports a restricted-access longitudinal claims
   extract (PROC IMPORT of a network CSV). That import is replaced below
   with a small synthetic DATALINES cohort shaped to the same columns the
   downstream DATA MGMT step reads (PATID, NAFLD_indexdate, DOByear,
   enrollment window, comorbidity flags + *_index dates, SEX1, region).
   No real patient data appears anywhere in this bundle -- every row below
   is fabricated. Everything from "proc format" through the closing
   "run;" of data a1 is the author's own derivation logic, unmodified. */

data a;
  length _naf_c _es_c _ee_c _hcc_c _cc_c $10;
  input PATID $ _naf_c $ DOByear _es_c $
        _ee_c $ SEX1 region_final
        HCC _hcc_c $ CC _cc_c $
        HBV HCV HIV ALD otherliverdiseases DCC Varices gibleed overweight obese
        MI CHF CKD PVD COPD Rheuma pcp1 Cerebrovascular Dementia Mildliver
        ModerateSevereLiver Plegia pepticulcer hyperlipidemia hypertension
        dm_uncomplicated dm_complicated malignancy1 malignancy2;
  /* dates read as tokens above, then informatted here -- avoids a Jenner
     list-input bug where an inline date informat on a variable whose value
     is a missing "." desyncs the scan pointer for whatever follows it
     (reported upstream; not part of this bundle) */
  NAFLD_indexdate   = input(_naf_c,  ?? mmddyy10.);
  Enrollment_start  = input(_es_c,   ?? mmddyy10.);
  Enrollment_end    = input(_ee_c,   ?? mmddyy10.);
  HCC_index         = input(_hcc_c,  ?? mmddyy10.);
  CC_index          = input(_cc_c,   ?? mmddyy10.);
  format NAFLD_indexdate Enrollment_start Enrollment_end HCC_index CC_index mmddyy10.;
  drop _naf_c _es_c _ee_c _hcc_c _cc_c;
  datalines;
P0001 01/24/2016 1952 03/24/2016 12/31/2021 1 5 1 01/01/2020 1 09/20/2016 1 0 0 0 0 0 0 1 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
P0002 05/03/2006 1989 07/09/2006 12/31/2021 2 3 0 . 0 . 0 0 0 1 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 0 0 0 0 0 0 0 0 0 0
P0003 12/19/2014 1962 06/08/2012 12/31/2021 1 5 0 . 0 . 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 0 0 0 0 0 0
P0004 06/25/2009 1945 10/11/2007 12/31/2021 2 1 1 05/08/2012 1 02/03/2011 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 1 0 0 1 0 1 1
P0005 02/17/2006 1950 04/18/2005 12/31/2021 1 5 0 . 0 . 0 0 0 0 0 0 0 1 0 0 1 0 0 0 0 0 0 0 0 0 1 0 0 0 0 0 1 0 0
P0006 07/16/2009 1965 01/06/2009 12/31/2021 2 1 0 . 0 . 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
P0007 05/07/2012 1977 04/09/2010 12/31/2021 2 2 0 . 0 . 0 0 1 0 0 0 1 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 0 0 0 0 0 0
P0008 12/11/2015 1948 09/16/2013 12/31/2021 2 1 1 05/02/2019 1 11/09/2015 0 0 0 0 0 0 0 0 1 0 0 0 1 0 0 0 1 0 0 0 0 0 0 0 0 0 0 0 0
P0009 01/06/2008 1982 11/28/2007 12/31/2021 1 3 0 . 0 . 0 1 0 0 0 0 0 0 0 0 0 0 1 0 0 0 0 0 0 1 0 0 0 0 1 0 0 0 0
P0010 07/19/2014 1947 12/14/2013 12/31/2021 1 5 0 . 0 . 0 0 0 0 1 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 0 0
P0011 09/16/2013 1985 11/03/2011 12/31/2021 2 5 0 . 0 . 0 0 0 0 0 0 1 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
P0012 11/17/2008 1970 08/20/2006 12/31/2021 2 5 0 . 1 08/09/2009 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 0 1 0 0 0 0
P0013 07/18/2010 1982 08/08/2008 12/31/2021 2 4 0 . 0 . 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 1
P0014 01/08/2016 1947 04/05/2016 12/31/2021 2 1 0 . 0 . 0 0 0 0 0 0 0 0 0 1 0 0 0 0 0 1 0 0 0 0 0 0 0 0 0 0 0 0 0
P0015 07/27/2011 1966 06/21/2011 12/31/2021 2 2 0 . 0 . 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 0 0 0 0 0 1 0 0 0
P0016 12/16/2013 1976 08/26/2011 12/31/2021 1 1 0 . 0 . 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
P0017 09/10/2006 1979 02/28/2006 12/31/2021 1 5 0 . 0 . 0 0 0 0 0 1 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0
P0018 05/22/2016 1940 03/18/2016 12/31/2021 1 2 1 12/20/2020 0 . 1 0 0 0 1 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 0 0 0 0 0 0 0 0 0
P0019 12/11/2020 1973 02/08/2019 12/31/2021 1 3 0 . 0 . 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 0 0 0 1 0 0 1
P0020 10/25/2014 1966 01/07/2012 12/31/2021 2 5 1 08/23/2017 0 . 1 0 0 0 0 1 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0
;
run;

* **********************;
* Data formats;
 proc format;
   value sexfmt 1='Male'  2='Female';
   value yesnofmt 1='Yes' .,0=' No';
   value regionfmt 1='Northeast' 2='North Central' 3='South' 4='West' 5='Unknown';
   value aefmt 1='HCC';


* //////////////////////////;
* DATA MGMT;

  data a1; set a;
   format
    ald_index pepulcer_index plegia_index /* cerebrovascular_index chf_index pvd_index */
    ckd_index dcc_index copd_index  hbV_index hcc_index gibleed_index mildliver_index
    hcv_index hiv_index plegia_index dementia_index overweight_index obese_index mildliver_index
    medsev_liver_index  mmddyy10.;

    Age = round((NAFLD_indexdate-mdy(7,1,DOByear))/365.25);
    Age_le60=(age < 60);
    Enrollment_time=round(Enrollment_end-enrollment_start);
    Enrollment_12mth_flag=Enrollment_time < 366;

* create age category;
   if 18 <= age <= 29 then Age_cat ='1. 18-29'; else
   if 30 <= age <= 39 then Age_cat ='2. 30-39'; else
   if 40 <= age <= 49 then Age_cat ='3. 40-49'; else
   if 50 <= age <= 59 then Age_cat ='4. 50-59'; else
   if 60 <= age <= 69 then Age_cat ='5. 60-69'; else
   if 70 <= age <= 79 then Age_cat ='6. 70-79'; else
   if 80 <= age <= 110 then Age_cat ='7. 80+';

* create second age category (Dr Lai 5/10/23);
   if  0 <= age <  40 then Age_cat2 ='1. <40  '; else
   if 40 <= age <= 49 then Age_cat2 ='2. 40-49'; else
   if 50 <= age <= 59 then Age_cat2 ='3. 50-59'; else
   if 60 <= age <= 69 then Age_cat2 ='4. 60-69'; else
   if 70 <= age <= 110 then Age_cat2 ='5. 80+';

* create index year category;
   NAFLD_year=year(nafld_indexdate);
   if 2006 <= year(nafld_indexdate) <= 2010 then NAFLD_Indexyear_cat ='1. 2006-2010'; else
   if 2011 <= year(nafld_indexdate) <= 2015 then NAFLD_Indexyear_cat ='2. 2011-2015'; else
   if 2016 <= year(nafld_indexdate) <= 2021 then NAFLD_Indexyear_cat ='3. 2016-2021';

* convert missing to 'No';
   array x(*) HCC HBV HCV HIV ALD otherliverdiseases CC DCC Varices gibleed overweight obese MI CHF CKD PVD COPD Rheuma pcp1
              Overweight Cerebrovascular Dementia Mildliver ModerateSevereLiver Plegia pvd pepticulcer hyperlipidemia hypertension
              dm_uncomplicated dm_complicated malignancy1 malignancy2 ;
    do i = 1 to dim(x);
     if x(i)=. then x(i)=0; end; drop i;

* create viral combo variable;
   Viral_hep=(HBV=1 OR HCV=1);

* create non-liver cancer variable;
    non_liver_cancer=(malignancy1=1 OR malignancy2=1);

* calc study time;
   if HCC_index ne . then do;
      HCC_prior_excl=(HCC_index <= NAFLD_indexdate); end;
   else HCC_prior_excl=0;

   if HCC_index ne . then do;
      HCC_time = (HCC_index - nafld_indexdate); end;
   else HCC_Time = enrollment_end - NAFLD_indexdate;
      HCC_timeYrs=(HCC_time/365.25);

 *** Calculate the Charlson Comorbidity Score for prior conditions;
  Cardiovascular = (MI OR CHF OR cerebrovascular or pvd);
  Charlson =
  1*(MI) +
  1*(CHF) +
  1*(PVD) +
  1*(Cardiovascular) +
  1*(COPD) +
  1*(dementia) +
  2*(plegia) +
  1*(DM_uncomplicated) +
  2*(DM_complicated) +
  2*(CKD) +
  1*(mildliver) +
  3*(Moderatesevereliver) +
  1*(pepticulcer) +
  1*(rheuma) +
  6*(HIV);

   label
      PATID                    = 'Patient ID'
      NAFLD_indexdate          = 'NAFLD Index Date'
      Age                      = 'Age, yrs'
      Charlson                 = 'Charlson Comorbidity Score'
      non_liver_cancer         = 'Non-liver Cancer';

   format Sex1 sexfmt. region_final regionfmt.
          HCC HBV HCV HIV ALD otherliverdiseases CC DCC varices gibleed overweight obese MI CHF PVD COPD Rheuma
          Cerebrovascular Dementia Mildliver Plegia ModerateSevereLiver CKD dm_uncomplicated dm_complicated
          hyperlipidemia hypertension pepticulcer hcc_prior_excl viral_hep age_le60
          Enrollment_12mth_flag cardiovascular age_le60 non_liver_cancer yesnofmt.; run;

* for CONSORT graph;
  proc sql; select count(*) from a; quit;
  proc freq data=a1; tables viral_hep  ald otherliverdiseases hcc_prior_excl Enrollment_12mth_flag; run;
  proc freq data=a1; tables viral_hep* ald *otherliverdiseases* hcc_prior_excl* Enrollment_12mth_flag /list; run;

proc means data=a1 maxdec=1 n mean stddev; var age charlson; run;
