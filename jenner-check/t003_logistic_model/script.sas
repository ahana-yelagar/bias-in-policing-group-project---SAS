/* Adapted from Project1-Correct.sas (ahana-yelagar/bias-in-policing-group-project---SAS)
   Original fits a PROC LOGISTIC model of citation_issued on age, race, time-of-day category,
   weekday, time-of-month, sex and stop reason (lines 140-143 of the original script) as the
   core bias-in-policing analysis. Here the same field names and MODEL/CLASS statements are
   run unmodified against synthetic rows matching the Stanford Open Policing Project Durham,
   NC field layout (https://openpolicing.stanford.edu/data/). */

data police;
	length time_cat $12 Weekday $9 time_of_month $6 subject_sex $6 reason_for_stop $20 subject_race $20;
	input age_numeric time_cat $ Weekday $ time_of_month $ subject_sex $ reason_for_stop $ subject_race $ citation_issued $;
	datalines;
34 Morning Monday first3 Male Speeding White TRUE
27 Afternoon Tuesday last1 Female EquipmentViolation Black FALSE
51 Evening Wednesday first3 Male Speeding Hispanic TRUE
19 LateNight Thursday last1 Female Other White FALSE
44 Morning Friday first3 Male Speeding Black TRUE
38 Afternoon Saturday last1 Female EquipmentViolation Hispanic TRUE
29 Night Sunday first3 Male Other White FALSE
61 EarlyMorning Monday last1 Female Speeding Black FALSE
22 Morning Tuesday first3 Male EquipmentViolation White TRUE
33 Afternoon Wednesday last1 Female Other Hispanic TRUE
45 Evening Thursday first3 Male Speeding Black FALSE
26 Morning Friday last1 Female EquipmentViolation White TRUE
41 Afternoon Saturday first3 Male Other Hispanic FALSE
53 Morning Sunday last1 Female Speeding White TRUE
31 Morning Monday first3 Female Speeding White FALSE
48 Afternoon Tuesday last1 Male EquipmentViolation Black TRUE
24 Evening Wednesday first3 Female Speeding Hispanic FALSE
36 LateNight Thursday last1 Male Other White TRUE
55 Morning Friday first3 Female Speeding Black FALSE
28 Afternoon Saturday last1 Male EquipmentViolation Hispanic FALSE
42 Night Sunday first3 Female Other White TRUE
39 EarlyMorning Monday last1 Male Speeding Black TRUE
25 Morning Tuesday first3 Female EquipmentViolation White FALSE
47 Afternoon Wednesday last1 Male Other Hispanic FALSE
30 Evening Thursday first3 Female Speeding Black TRUE
59 Morning Friday last1 Male EquipmentViolation White FALSE
21 Afternoon Saturday first3 Female Other Hispanic TRUE
46 Morning Sunday last1 Male Speeding White FALSE
;
run;

/***Create GLM***/
proc logistic data = police;
	class time_cat weekday time_of_month subject_sex reason_for_stop subject_race / param = reference;
	model citation_issued(event = 'TRUE') = age_numeric subject_race time_cat weekday time_of_month subject_sex reason_for_stop subject_race / clparm = both;
run;
