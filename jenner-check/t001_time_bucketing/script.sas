/* Adapted from Project1-Correct.sas (ahana-yelagar/bias-in-policing-group-project---SAS)
   Original reads a Stanford Open Policing Project extract via:
     proc import out = police datafile = "/home/u63559049/Project 1/nc_durham_2020_04_01.csv" ...
   Here the same schema (date, time, subject_age) is seeded inline via DATALINES with
   synthetic rows matching the Stanford Open Policing Project Durham, NC field layout
   (https://openpolicing.stanford.edu/data/) so the cleaning/bucketing logic below runs
   unmodified against the same column names and time format the original script expects. */

data police;
	length time_na $8;
	input date :mmddyy10. time :$8. subject_age $;
	format date mmddyy10.;
	datalines;
01/03/2014 01:15:00 34
01/04/2014 05:40:00 27
01/05/2014 09:05:00 51
01/06/2014 13:22:00 19
01/07/2014 17:48:00 44
01/08/2014 21:10:00 38
01/09/2014 NA 29
01/10/2014 23:59:00 61
01/11/2014 00:30:00 22
01/12/2014 07:15:00 33
01/13/2014 11:50:00 45
01/14/2014 15:05:00 26
;
run;

/*** Clean Time ***/
/*Make "NA" = "00:00:00"*/
data police;
	set police;
	time_na = time;

	if time in ("NA")
		then time_na = "00:00:00";
run;

/*Convert to a numeric time format*/
data police;
	set police;
	time_numeric = input(time_na, time8.);
	format time_numeric time8.;
run;

/*
Divide into categories as shown -
- 00:00:01 < x <= 04:00:00 = Late Night
- 04:00:00 < x <= 08:00:00 = Early Morning
- 08:00:00 < x <= 12:00:00 = Morning
- 12:00:00 < x <= 16:00:00 = Afternoon
- 16:00:00 < x <= 20:00:00 = Evening
- 20:00:00 < x < 00:00:00 = Night
- N/a values (00:00:00) = x = Other
*/
data police;
	set police;
	if '00:00:01't <= time_numeric <= '04:00:00't then time_cat = 'Late Night';
	else if '04:00:01't <= time_numeric <= '08:00:00't then time_cat = 'Early Morning';
	else if '08:00:01't <= time_numeric <= '12:00:00't then time_cat = 'Morning';
	else if '12:00:01't <= time_numeric <= '16:00:00't then time_cat = 'Afternoon';
	else if '16:00:01't <= time_numeric <= '20:00:00't then time_cat = 'Evening';
	else if '20:00:01't <= time_numeric <= '23:59:59't then time_cat = 'Night';
	else time_cat = 'Other';
run;

/***Clean Date***/
/*Convert date into day numbers only*/
data police;
	set police;
	day_num = date;
	day_num = day(date);
run;

/*Create new column to specify whether the event is in the first three weeks or the last week of the month*/
data police;
	set police;
	if day_num < "21" then time_of_month = "first3" ;
	else time_of_month = "last1";
run;

proc freq data = police;
	tables time_of_month;
run;

/* Make a column for days of the week by using the date column */
data police;
	set police;
	weekday = weekday(date);
run;

proc print data = police;
	var date time time_cat time_of_month weekday subject_age;
run;
