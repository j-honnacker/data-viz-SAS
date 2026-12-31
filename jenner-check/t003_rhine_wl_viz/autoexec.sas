/* cap input rows for the captured run */
options obs=100;

/* mock stand-in for data_stg1/rhine_wl_1996_2018 (90 consecutive days) */
libname data ".";
data data.rhine_wl_1996_2018;
	format date date11.;
	do i = 0 to 89;
		date = '01jan1996'd + i;
		water_level = round(300 + 120*sin(i/9) + mod(i*37,40));
		output;
	end;
	drop i;
run;
