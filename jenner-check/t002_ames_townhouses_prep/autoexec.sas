/* cap input rows for the captured run */
options obs=100;

/* mock stand-in for the Ames housing rows (deterministic, 60 rows) */
data ames_mock;
	length Bldg_Type Functional House_Style Garage_Type Kitchen_Qual $8;
	do i = 1 to 60;
		Bldg_Type      = ifc(mod(i,2)=0, "TwnhsE", "Twnhs");
		Functional     = scan("Typ Typ Min1 Min2", mod(i,4)+1);
		House_Style    = ifc(mod(i,3)=0, "2Story", "1Story");
		Garage_Type    = ifc(mod(i,5)=0, "Detchd", "Attchd");
		Kitchen_Qual   = scan("TA Gd Ex", mod(i,3)+1);
		Bedroom_AbvGr  = 1 + mod(i,3);
		Kitchen_AbvGr  = 1;
		Overall_Qual   = 5 + mod(i,4);
		Overall_Cond   = 5 + mod(i,3);
		Bsmt_Full_Bath = mod(i,2);
		Full_Bath      = 1 + mod(i,2);
		Bsmt_Half_Bath = 0;
		Half_Bath      = mod(i,2);
		Fireplaces     = mod(i,2);
		Year_Built     = 1975 + mod(i*7,35);
		Year_Remod_Add = Year_Built + mod(i,5);
		Yr_Sold        = 2006 + mod(i,5);
		Lot_Area       = 1500 + mod(i*131,2500);
		Total_Bsmt_SF  = 400 + mod(i*97,900);
		SalePrice      = 90000 + Total_Bsmt_SF*60 + Overall_Qual*4000 + mod(i*1237,15000);
		output;
	end;
	drop i;
run;

/* stand-ins for the d_stg1 / d_stg2 libraries the script expects */
libname d_stg1 ".";
libname d_stg2 ".";
data d_stg1.ames;
	set ames_mock;
run;
