**#Figure 1
use "$root\aia_monthidx.dta", clear
twoway line americainventsact Time if Time >= td(01jan2009) & Time <= td(01dec2016), ytitle("Search Index(0-100)")
graph export "$root\fig1.png", replace

**#Figure 2
use "$root\survival_anlys_data.dta", clear
collapse (sum) filing_n, by(week_index ff_domestic) 
twoway ///
    (line filing_n week_index if ff_domestic == 1, lcolor(blue)) ///
    (line filing_n week_index if ff_domestic == 0, lcolor(orange)), ///
    legend(order(1 "U.S.-first" 2 "Foreign-first" ) cols(2) region(margin(vsmall) fcolor(none) lcolor(none)) symxsize(6) symysize(3) size(small) position(11) ring(0)) ///
    text(24000 0 "{bf:Implementation}", color(black) size(small)) ///
    text(23000 0 "{bf:(Mar 2013)}", color(black) size(small)) ///
	xline(0, lcolor(gray) lwidth(thin) lpattern(dash)) ///
    text(20000 -78 "{bf:Announcement}", color(black) size(small)) ///
    text(19000 -78 "{bf:(Sep 2011))}", color(black) size(small)) ///
	xline(-78, lcolor(gray) lwidth(thin) lpattern(dash)) ///
	ytitle("Number of Patent Applications") xtitle("Week") ///
    title("Number of Patent Applications by First Filing Country and Week", size(medium))
graph export "$root\fig2.png", replace	
	
**#Figure 3
use "$root\survival_anlys_data.dta", clear
collapse (sum) filing_n, by(week_index row_mode_new ff_domestic) 
merge m:1 week_index using "$root\aia_shifting_monthidx.dta"
drop if _merge == 2
rename _merge merge_monidx
replace lag9_shiftmonthidx_sum_100 = 0 if lag9_shiftmonthidx_sum_100 == .
gen lag9_shftmonidx100_dom = lag9_shiftmonthidx_sum_100*ff_domestic

gen ln_filing = log(filing_n)

gen year = .
	replace year = 3 if week_index>=-533 & week_index <= -481
	replace year = 4 if week_index>=-480 & week_index <= -429
	replace year = 5 if week_index>=-428 & week_index <= -377
	replace year = 6 if week_index>=-376 & week_index <= -325
	replace year = 7 if week_index>=-324 & week_index <= -273
	replace year = 8 if week_index>=-272 & week_index <= -220
	replace year = 9 if week_index>=-219 & week_index <= -168
	replace year = 10 if week_index>=-167 & week_index <= -116
	replace year = 11 if week_index>=-115 & week_index <= -64
	replace year = 12 if week_index>=-63 & week_index <= -12
	replace year = 13 if week_index>=-11 & week_index <= 41
	replace year = 14 if week_index>=42 & week_index <= 93
	replace year = 15 if week_index>=94 & week_index <= 145
	replace year = 16 if week_index>=146 & week_index <= 197
	replace year = 17 if week_index>=198 & week_index <= 249
	replace year = 18 if week_index>=250 & week_index <= 301
	replace year = 19 if week_index>=302 & week_index <= 354
	replace year = 20 if week_index>=355 & week_index <= 406
	replace year = 21 if week_index>=407 & week_index <= 458 
	replace year = 22 if week_index>=459

gen bill = 0
	replace bill = 1 if week_index >= -106 & week_index <= -79
gen ann_new1 = 0
	replace ann_new1 = 1 if week_index >=-78 & week_index <= -5
gen ann_new2 = 0
	replace ann_new2 = 1 if week_index >=-78 & week_index <= -1
gen pre_imp3 = 0
	replace pre_imp3 = 1 if week_index == -4
gen pre_imp4 = 0
	replace pre_imp4 = 1 if week_index == -3
gen pre_imp5 = 0
	replace pre_imp5 = 1 if week_index == -2
gen pre_imp6 = 0
	replace pre_imp6 = 1 if week_index == -1
gen imp = 0
	replace imp = 1 if week_index >= 0

gen bill_ffdomestic = bill*ff_domestic
gen a_ffdomestic_new1 = ann_new1*ff_domestic
gen a_ffdomestic_new2 = ann_new2*ff_domestic
gen pi_ffdomestic3 = pre_imp3*ff_domestic
gen pi_ffdomestic4 = pre_imp4*ff_domestic
gen pi_ffdomestic5 = pre_imp5*ff_domestic
gen pi_ffdomestic6 = pre_imp6*ff_domestic	
gen i_ffdomestic = imp*ff_domestic

egen group_fs = group(ff_domestic row_mode_new)
egen group_sy = group(row_mode_new year)

gen test2 = week_index + 201
	replace test2 = 0  if week_index < -201
	
eststo es11: reghdfe filing_n ib11.test2##ff_domestic lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom if week_index >= -200 & week_index <= 104,  absorb(group_fs group_sy)
coefplot, keep(*.test2#1.ff_domestic) vertical base mcolor("106 208 200") ciopts(lcolor("118 152 160")) ///
	xlabel(1 "2009May16" 122 "2011Sep17" 160 "2012Jun9" 200 "2013Mar16" 252 "2014Mar15" 304 "2015May14", angle(45)) ///
	yline(0,lcolor("106 208 200") lpattern(dash)) xline(122 200, lcolor("236 196 77")) ///
    title("Event Study: the Impact of the AIA on Number of Filings") ///
    xtitle("Years (baseline = 2009Jul25, AIA Announcement = 2011Sep16, AIA Implementation= 2013Mar16)", size(small) ) ///
    ytitle("Estimated Coefficients")
graph export "$root\fig3.png", replace

**#Figure A.1.	
eststo es51: reghdfe filing_n ib51.test2##ff_domestic lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom if week_index >= -200 & week_index <= 104,  absorb(group_fs group_sy)

eststo es101: reghdfe filing_n ib101.test2##ff_domestic lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom if week_index >= -200 & week_index <= 104,  absorb(group_fs group_sy)
	
coefplot (es51,  label("Reference week -150")                      mcolor("236 196 77")  lcolor("236 196 77")) ///
         (es101, label("Reference week -100")                     mcolor("230 100 100") lcolor("230 100 100")) ///
         (es11,  label("Reference week -190 (main specification)") mcolor("106 208 200") lcolor("106 208 200")), ///
    keep(*.test2#1.ff_domestic) vertical base noci ///
    recast(connected) msize(vsmall) ///
    title("Event-Study Coefficients Under Alternative Reference Weeks") ///
    legend(order(3 1 2) position(6) rows(1) size(small)) ///
    xlabel(1 "2009May16" 122 "2011Sep17" 160 "2012Jun9" 200 "2013Mar16" 252 "2014Mar15" 304 "2015May14", angle(45)) ///
    yline(0, lcolor(gs10) lpattern(dash)) ///
    xline(122 200, lcolor("236 196 77") lpattern(shortdash)) ///
    xtitle("Date (AIA Announcement = 2011Sep16, Implementation = 2013Mar16)", size(small)) ///
    ytitle("Estimated Coefficients")

graph export "$root\figA1.png", replace
