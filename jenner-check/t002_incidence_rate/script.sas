/* Derived from "Final Incidence RT NAFLD.sas" (sdbarnett/NAFLD-Incidence),
   the "PT rate calculator" block (original comment: REPLACE DV AS NEEDED).
   In the original, dataset b is the fully derived analysis cohort (~698
   lines upstream of this point, built off a restricted-access longitudinal
   claims extract). Here b is replaced with a 40-row fully synthetic cohort
   carrying just the three columns this block actually consumes: hcc (the
   event flag), hcc_timeyrs (person-time), and cc_new (the 3-level
   cirrhosis-timing stratum the author derives earlier in the script). The
   PROC SQL aggregation, the Poisson-normal rate/CI formula, and the
   transpose-and-print reporting below are the author's own logic,
   unmodified except for the fix noted inline. */

data b;
  length cc_new $14;
  input PATID $ hcc hcc_timeyrs cc_new $14.;
  datalines;
P0001 0 1.68 0. No CC
P0002 1 5.45 0. No CC
P0003 1 5.17 0. No CC
P0004 0 0.88 0. No CC
P0005 0 8.30 0. No CC
P0006 0 6.35 2. CC  > 6mths
P0007 0 4.09 2. CC  > 6mths
P0008 1 8.61 0. No CC
P0009 0 1.35 0. No CC
P0010 0 1.97 0. No CC
P0011 0 3.85 0. No CC
P0012 1 0.78 0. No CC
P0013 0 4.39 0. No CC
P0014 0 4.64 0. No CC
P0015 0 7.05 0. No CC
P0016 0 5.35 2. CC  > 6mths
P0017 0 3.02 2. CC  > 6mths
P0018 1 4.30 1. CC <= 6mths
P0019 0 4.99 0. No CC
P0020 0 7.69 0. No CC
P0021 0 3.27 0. No CC
P0022 0 5.88 0. No CC
P0023 0 9.46 0. No CC
P0024 0 0.79 1. CC <= 6mths
P0025 0 9.93 1. CC <= 6mths
P0026 0 3.98 0. No CC
P0027 1 4.72 0. No CC
P0028 1 0.78 1. CC <= 6mths
P0029 0 2.63 0. No CC
P0030 0 0.99 0. No CC
P0031 0 8.86 1. CC <= 6mths
P0032 0 2.93 0. No CC
P0033 0 8.87 2. CC  > 6mths
P0034 0 1.93 0. No CC
P0035 0 4.95 0. No CC
P0036 0 0.24 0. No CC
P0037 0 5.75 2. CC  > 6mths
P0038 0 5.25 0. No CC
P0039 0 0.73 2. CC  > 6mths
P0040 0 8.77 1. CC <= 6mths
;
run;

proc format;
  value aefmt 1='HCC';
run;

* PT rate calculator
* REPLACE DV AS NEEDED;

%let AE1 = hcc;           * event/outcome;
%let AE0 = hcc_timeyrs;   * PT variable;

* creates event count numerator;
  data Long_N; set b;
    array x [*] &AE1;                    /* <== specify explanatory variables HERE */
     do varNum = 1 to dim(x);
      VarName = vname(x[varNum]);        /* variable name in char var              */
      Value = x[varNum];                 /* value for each variable for each obs   */
      output; end; run;

* creates PT denominator;
  data Long_D; set b;
    array x [*] &AE0;                    /* <== specify explanatory variables HERE */
     do varNum = 1 to dim(x);
      VarName = vname(x[varNum]);        /* variable name in char var              */
      Value = x[varNum];                 /* value for each variable for each obs   */
      output; end; run;


  %let dv = cc_new;
  proc sql; create table _temp as select distinct(varname), varnum from long_N; quit;
  proc sql; create table N as select varnum, &DV, sum(value) as N
            from long_N group by varnum, &DV order by &DV; quit;

  proc sql; create table D as  select varnum, &DV,  sum(value) as PT
            from long_D group by varnum, &DV order by &DV; quit;

  proc sql; create table PT1 as select N.&DV, N.*, D.PT
            from N N left join D D
            on N.varnum=D.varnum AND N.&DV=D.&DV order by N.&DV, N.varnum; quit;

  proc sql; create table PT2 as select PT1.*, _temp.varname from PT1 a left join _temp b
           on a.varnum=b.varnum order by a.&DV, b.varnum; quit;
  data PT3; set pt2; rate=round(n/pt*1000,.01);
                    LCL=round((n-1.96*(sqrt(n)))/pt*1000,.01);
                    UCL=round((n+1.96*(sqrt(n)))/pt*1000,.01);
                    array X LCL UCL; do i = 1 to dim(x); if x(i) <0.0 then x(i)=0.0; end;
            format rate lcl ucl 6.1 varnum aefmt.;
            rate_U_L=catx('~',rate,lcl,ucl); n_pt=catx('~',n,pt); /* rate w/CI */
            n_py_rate_U_L=catx('~',n,pt,rate,lcl,ucl); n_pt=catx('~',n,pt);  /* n pt rate w/CI */
            label rate='Rate per 1,000/PY'; run;
  proc sort data=pt3; by varnum; run;
  proc transpose data=pt3 out=pt3ta; by varnum; id &dv; var n_pt; run;
  proc print data=pt3ta; title "by &dv N, Person Years"; run;
  proc transpose data=pt3 out=pt3tb; by varnum; id &dv; var rate_u_l; run;
  proc print data=pt3tb; title "by &dv Rate per 1,000 PY"; run;
