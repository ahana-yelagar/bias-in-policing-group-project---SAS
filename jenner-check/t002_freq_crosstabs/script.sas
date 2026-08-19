/* Adapted from Project1-Correct.sas (ahana-yelagar/bias-in-policing-group-project---SAS)
   Original imports a Stanford Open Policing Project Durham, NC extract, then cross-tabs
   reason_for_stop / subject_sex / subject_race / time_of_month / weekday / time_cat against
   citation_issued via a series of PROC FREQ steps (lines 110-132 of the original script).
   Here the same field names are seeded inline via DATALINES with synthetic rows matching the
   Stanford Open Policing Project field layout (https://openpolicing.stanford.edu/data/) so the
   cross-tab logic below runs unmodified against the same variables and TABLES statements. */

data police;
	length reason_for_stop $20 subject_sex $6 subject_race $20 time_of_month $6
	       Weekday $9 time_cat $12 citation_issued $5;
	input reason_for_stop $ subject_sex $ subject_race $ time_of_month $ Weekday $ time_cat $ citation_issued $;
	datalines;
Speeding Male White first3 Monday Morning TRUE
Speeding Female Black last1 Tuesday Afternoon FALSE
EquipmentViolation Male Hispanic first3 Wednesday Evening TRUE
Other Female White last1 Thursday LateNight FALSE
Speeding Male Black first3 Friday Morning TRUE
EquipmentViolation Female Hispanic last1 Saturday Afternoon TRUE
Other Male White first3 Sunday Night FALSE
Speeding Female Black last1 Monday EarlyMorning FALSE
EquipmentViolation Male White first3 Tuesday Morning TRUE
Other Female Hispanic last1 Wednesday Afternoon TRUE
Speeding Male Black first3 Thursday Evening FALSE
EquipmentViolation Female White last1 Friday Morning TRUE
;
run;

/*Check categorical variables*/
proc freq data = police;
	tables reason_for_stop*citation_issued;
run;

proc freq data = police;
	tables subject_sex*citation_issued;
run;

proc freq data = police;
	tables subject_race*citation_issued;
run;

proc freq data = police;
	tables time_of_month*citation_issued;
run;

proc freq data = police;
	tables Weekday*citation_issued;
run;

proc freq data = police;
	tables time_cat*citation_issued;
run;
