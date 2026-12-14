********************************************************************************
* Note: Cox PH models are commented out due to long runtime (several hours). 
* 		To obtain the Cox PH model results,please navigate to the section 
*	    "**#Application abandonment --> **Cox" and uncomment the code block 
*  		(remove /* and */ ).
********************************************************************************
clear all

***************************
**#Number & Log of Filings
***************************
** Alternative baseline	
use "$root\survival_anlys_data.dta", clear
collapse (sum) filing_n granted, by(week_index ff_domestic small) /*18978 only 2004-2021 & utility patents*/
merge m:1 week_index using "$root\aia_shifting_monthidx.dta"
drop if _merge == 2
rename _merge merge_monidx
replace lag9_shiftmonthidx_sum_100 = 0 if lag9_shiftmonthidx_sum_100 == .
gen lag9_shftmonidx100_dom = lag9_shiftmonthidx_sum_100*ff_domestic
gen lag9_shftmonidx100_small = lag9_shiftmonthidx_sum_100*small
gen lag9_shftmonidx100_dom_small = lag9_shiftmonthidx_sum_100*ff_domestic*small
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

gen bill_small = bill*small
gen a_small_new1 = ann_new1*small
gen a_small_new2 = ann_new2*small
gen pi_small3 = pre_imp3*small
gen pi_small4 = pre_imp4*small
gen pi_small5 = pre_imp5*small
gen pi_small6 = pre_imp6*small	
gen i_small = imp*small

gen bill_triple = bill*ff_domestic*small
gen a_triple_new1 = ann_new1*ff_domestic*small
gen a_triple_new2 = ann_new2*ff_domestic*small
gen pi_triple3 = pre_imp3*ff_domestic*small
gen pi_triple4 = pre_imp4*ff_domestic*small
gen pi_triple5 = pre_imp5*ff_domestic*small
gen pi_triple6 = pre_imp6*ff_domestic*small
gen i_triple = imp*ff_domestic*small

gen ffdomestic_small = ff_domestic*small

eststo f2b: reghdfe filing_n bill ann_new1 pre_imp3 pre_imp4 pre_imp5 pre_imp6 imp ff_domestic small ffdomestic_small bill_ffdomestic bill_small bill_triple a_ffdomestic_new1 a_small_new1 a_triple_new1 pi_ffdomestic3 pi_small3 pi_triple3 pi_ffdomestic4 pi_small4 pi_triple4 pi_ffdomestic5 pi_small5 pi_triple5 pi_ffdomestic6 pi_small6 pi_triple6 i_ffdomestic i_small i_triple lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom lag9_shftmonidx100_small lag9_shftmonidx100_dom_small if week_index <= 454, absorb(year) vce(cluster week_index)
eststo l2b: reghdfe ln_filing bill ann_new1 pre_imp3 pre_imp4 pre_imp5 pre_imp6 imp ff_domestic small ffdomestic_small bill_ffdomestic bill_small bill_triple a_ffdomestic_new1 a_small_new1 a_triple_new1 pi_ffdomestic3 pi_small3 pi_triple3 pi_ffdomestic4 pi_small4 pi_triple4 pi_ffdomestic5 pi_small5 pi_triple5 pi_ffdomestic6 pi_small6 pi_triple6 i_ffdomestic i_small i_triple lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom lag9_shftmonidx100_small lag9_shftmonidx100_dom_small if week_index <= 454, absorb(year) vce(cluster week_index)

** Mean of Dep. Var.
sum filing_n ln_filing if week_index <= 454

collapse (sum) filing_n granted, by(week_index ff_domestic) /*18978 only 2004-2021 & utility patents*/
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

eststo f1b: reghdfe filing_n bill ann_new1 pre_imp3 pre_imp4 pre_imp5 pre_imp6 imp ff_domestic bill_ffdomestic a_ffdomestic_new1 pi_ffdomestic3 pi_ffdomestic4 pi_ffdomestic5 pi_ffdomestic6 i_ffdomestic lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom if week_index <= 454, absorb(year) vce(cluster week_index)	
eststo l1b: reghdfe ln_filing bill ann_new1 pre_imp3 pre_imp4 pre_imp5 pre_imp6 imp ff_domestic bill_ffdomestic a_ffdomestic_new1 pi_ffdomestic3 pi_ffdomestic4 pi_ffdomestic5 pi_ffdomestic6 i_ffdomestic lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom if week_index <= 454, absorb(year) vce(cluster week_index)	

** Mean of Dep. Var.
sum filing_n ln_filing if week_index <= 454

** Alternative control group
use "$root\survival_anlys_data.dta", clear
replace prior_nation = "UNITED STATES OF AMERICA" if prior_nation == ""
collapse (sum) filing_n granted, by(week_index prior_nation ff_domestic small) /*266209*/
merge m:1 week_index using "$root\aia_shifting_monthidx.dta"
drop if _merge == 2
rename _merge merge_monidx
replace lag9_shiftmonthidx_sum_100 = 0 if lag9_shiftmonthidx_sum_100 == .
gen lag9_shftmonidx100_dom = lag9_shiftmonthidx_sum_100*ff_domestic
gen lag9_shftmonidx100_small = lag9_shiftmonthidx_sum_100*small
gen lag9_shftmonidx100_dom_small = lag9_shiftmonthidx_sum_100*ff_domestic*small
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

gen bill_small = bill*small
gen a_small_new1 = ann_new1*small
gen a_small_new2 = ann_new2*small
gen pi_small3 = pre_imp3*small
gen pi_small4 = pre_imp4*small
gen pi_small5 = pre_imp5*small
gen pi_small6 = pre_imp6*small	
gen i_small = imp*small

gen bill_triple = bill*ff_domestic*small
gen a_triple_new1 = ann_new1*ff_domestic*small
gen a_triple_new2 = ann_new2*ff_domestic*small
gen pi_triple3 = pre_imp3*ff_domestic*small
gen pi_triple4 = pre_imp4*ff_domestic*small
gen pi_triple5 = pre_imp5*ff_domestic*small
gen pi_triple6 = pre_imp6*ff_domestic*small
gen i_triple = imp*ff_domestic*small

gen ffdomestic_small = ff_domestic*small

eststo f2j: reghdfe filing_n ann_new1 pre_imp3 pre_imp4 pre_imp5 pre_imp6 imp ff_domestic small ffdomestic_small a_ffdomestic_new1 a_small_new1 a_triple_new1 pi_ffdomestic3 pi_small3 pi_triple3 pi_ffdomestic4 pi_small4 pi_triple4 pi_ffdomestic5 pi_small5 pi_triple5 pi_ffdomestic6 pi_small6 pi_triple6 i_ffdomestic i_small i_triple lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom lag9_shftmonidx100_small lag9_shftmonidx100_dom_small if inlist(prior_nation, "UNITED STATES OF AMERICA","JAPAN") & week_index <= 454, absorb(year) vce(cluster week_index)
eststo l2j: reghdfe ln_filing ann_new1 pre_imp3 pre_imp4 pre_imp5 pre_imp6 imp ff_domestic small ffdomestic_small a_ffdomestic_new1 a_small_new1 a_triple_new1 pi_ffdomestic3 pi_small3 pi_triple3 pi_ffdomestic4 pi_small4 pi_triple4 pi_ffdomestic5 pi_small5 pi_triple5 pi_ffdomestic6 pi_small6 pi_triple6 i_ffdomestic i_small i_triple lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom lag9_shftmonidx100_small lag9_shftmonidx100_dom_small if inlist(prior_nation, "UNITED STATES OF AMERICA","JAPAN") & week_index <= 454, absorb(year) vce(cluster week_index)

** Mean of Dep. Var.
sum filing_n ln_filing if inlist(prior_nation, "UNITED STATES OF AMERICA","JAPAN") & week_index <= 454

collapse (sum) filing_n granted, by(week_index prior_nation ff_domestic) /*176628*/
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

eststo f1j: reghdfe filing_n ann_new1 pre_imp3 pre_imp4 pre_imp5 pre_imp6 imp ff_domestic a_ffdomestic_new1 pi_ffdomestic3 pi_ffdomestic4 pi_ffdomestic5 pi_ffdomestic6 i_ffdomestic lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom if inlist(prior_nation, "UNITED STATES OF AMERICA","JAPAN") & week_index <= 454, absorb(year) vce(cluster week_index)	
eststo l1j: reghdfe ln_filing ann_new1 pre_imp3 pre_imp4 pre_imp5 pre_imp6 imp ff_domestic a_ffdomestic_new1 pi_ffdomestic3 pi_ffdomestic4 pi_ffdomestic5 pi_ffdomestic6 i_ffdomestic lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom if inlist(prior_nation, "UNITED STATES OF AMERICA","JAPAN") & week_index <= 454, absorb(year) vce(cluster week_index)

** Mean of Dep. Var.
sum filing_n ln_filing if inlist(prior_nation, "UNITED STATES OF AMERICA","JAPAN") & week_index <= 454
	
** By technology sector
use "$root\survival_anlys_data.dta", clear
collapse (sum) filing_n granted, by(week_index row_mode_new ff_domestic small) /*38496 only 2004-2021 & utility patents....20260430:37313?*/
drop if row_mode_new == ""	/*35468......20260430:35468*/
merge m:1 week_index using "$root\aia_shifting_monthidx.dta"
drop if _merge == 2
rename _merge merge_monidx
replace lag9_shiftmonthidx_sum_100 = 0 if lag9_shiftmonthidx_sum_100 == .
gen lag9_shftmonidx100_dom = lag9_shiftmonthidx_sum_100*ff_domestic
gen lag9_shftmonidx100_small = lag9_shiftmonthidx_sum_100*small
gen lag9_shftmonidx100_dom_small = lag9_shiftmonthidx_sum_100*ff_domestic*small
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

gen bill_small = bill*small
gen a_small_new1 = ann_new1*small
gen a_small_new2 = ann_new2*small
gen pi_small3 = pre_imp3*small
gen pi_small4 = pre_imp4*small
gen pi_small5 = pre_imp5*small
gen pi_small6 = pre_imp6*small	
gen i_small = imp*small

gen bill_triple = bill*ff_domestic*small
gen a_triple_new1 = ann_new1*ff_domestic*small
gen a_triple_new2 = ann_new2*ff_domestic*small
gen pi_triple3 = pre_imp3*ff_domestic*small
gen pi_triple4 = pre_imp4*ff_domestic*small
gen pi_triple5 = pre_imp5*ff_domestic*small
gen pi_triple6 = pre_imp6*ff_domestic*small
gen i_triple = imp*ff_domestic*small

gen ffdomestic_small = ff_domestic*small

eststo f2tg: reghdfe filing_n ann_new1 pre_imp3 pre_imp4 pre_imp5 pre_imp6 imp ff_domestic small ffdomestic_small a_ffdomestic_new1 a_small_new1 a_triple_new1 pi_ffdomestic3 pi_small3 pi_triple3 pi_ffdomestic4 pi_small4 pi_triple4 pi_ffdomestic5 pi_small5 pi_triple5 pi_ffdomestic6 pi_small6 pi_triple6 i_ffdomestic i_small i_triple lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom lag9_shftmonidx100_small lag9_shftmonidx100_dom_small if row_mode_new == "G" & week_index <= 454, absorb(year) vce(cluster week_index)
eststo f2th: reghdfe filing_n ann_new1 pre_imp3 pre_imp4 pre_imp5 pre_imp6 imp ff_domestic small ffdomestic_small  a_ffdomestic_new1 a_small_new1 a_triple_new1 pi_ffdomestic3 pi_small3 pi_triple3 pi_ffdomestic4 pi_small4 pi_triple4 pi_ffdomestic5 pi_small5 pi_triple5 pi_ffdomestic6 pi_small6 pi_triple6 i_ffdomestic i_small i_triple lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom lag9_shftmonidx100_small lag9_shftmonidx100_dom_small if row_mode_new == "H" & week_index <= 454, absorb(year) vce(cluster week_index)
eststo f2ta: reghdfe filing_n ann_new1 pre_imp3 pre_imp4 pre_imp5 pre_imp6 imp ff_domestic small ffdomestic_small  a_ffdomestic_new1 a_small_new1 a_triple_new1 pi_ffdomestic3 pi_small3 pi_triple3 pi_ffdomestic4 pi_small4 pi_triple4 pi_ffdomestic5 pi_small5 pi_triple5 pi_ffdomestic6 pi_small6 pi_triple6 i_ffdomestic i_small i_triple lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom lag9_shftmonidx100_small lag9_shftmonidx100_dom_small if row_mode_new == "A" & week_index <= 454, absorb(year) vce(cluster week_index)
eststo l2tg: reghdfe ln_filing ann_new1 pre_imp3 pre_imp4 pre_imp5 pre_imp6 imp ff_domestic small ffdomestic_small a_ffdomestic_new1 a_small_new1 a_triple_new1 pi_ffdomestic3 pi_small3 pi_triple3 pi_ffdomestic4 pi_small4 pi_triple4 pi_ffdomestic5 pi_small5 pi_triple5 pi_ffdomestic6 pi_small6 pi_triple6 i_ffdomestic i_small i_triple lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom lag9_shftmonidx100_small lag9_shftmonidx100_dom_small if row_mode_new == "G" & week_index <= 454, absorb(year) vce(cluster week_index)
eststo l2th: reghdfe ln_filing ann_new1 pre_imp3 pre_imp4 pre_imp5 pre_imp6 imp ff_domestic small ffdomestic_small  a_ffdomestic_new1 a_small_new1 a_triple_new1 pi_ffdomestic3 pi_small3 pi_triple3 pi_ffdomestic4 pi_small4 pi_triple4 pi_ffdomestic5 pi_small5 pi_triple5 pi_ffdomestic6 pi_small6 pi_triple6 i_ffdomestic i_small i_triple lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom lag9_shftmonidx100_small lag9_shftmonidx100_dom_small if row_mode_new == "H" & week_index <= 454, absorb(year) vce(cluster week_index)
eststo l2ta: reghdfe ln_filing ann_new1 pre_imp3 pre_imp4 pre_imp5 pre_imp6 imp ff_domestic small ffdomestic_small  a_ffdomestic_new1 a_small_new1 a_triple_new1 pi_ffdomestic3 pi_small3 pi_triple3 pi_ffdomestic4 pi_small4 pi_triple4 pi_ffdomestic5 pi_small5 pi_triple5 pi_ffdomestic6 pi_small6 pi_triple6 i_ffdomestic i_small i_triple lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom lag9_shftmonidx100_small lag9_shftmonidx100_dom_small if row_mode_new == "A" & week_index <= 454, absorb(year) vce(cluster week_index)

** Mean of Dep. Var.
sum filing_n ln_filing if row_mode_new == "G" & week_index <= 454
sum filing_n ln_filing if row_mode_new == "H" & week_index <= 454
sum filing_n ln_filing if row_mode_new == "A" & week_index <= 454

collapse (sum) filing_n granted, by(week_index row_mode_new ff_domestic) /*18978 only 2004-2021 & utility patents*/
drop if row_mode_new == ""	/*17854*/	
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

eststo f1tg: reghdfe filing_n ann_new1 pre_imp3 pre_imp4 pre_imp5 pre_imp6 imp ff_domestic a_ffdomestic_new1 pi_ffdomestic3 pi_ffdomestic4 pi_ffdomestic5 pi_ffdomestic6 i_ffdomestic lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom if row_mode_new == "G" & week_index <= 454, absorb(year) vce(cluster week_index)	
eststo f1th: reghdfe filing_n ann_new1 pre_imp3 pre_imp4 pre_imp5 pre_imp6 imp ff_domestic a_ffdomestic_new1 pi_ffdomestic3 pi_ffdomestic4 pi_ffdomestic5 pi_ffdomestic6 i_ffdomestic lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom if row_mode_new == "H" & week_index <= 454, absorb(year) vce(cluster week_index)	
eststo f1ta: reghdfe filing_n ann_new1 pre_imp3 pre_imp4 pre_imp5 pre_imp6 imp ff_domestic a_ffdomestic_new1 pi_ffdomestic3 pi_ffdomestic4 pi_ffdomestic5 pi_ffdomestic6 i_ffdomestic lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom if row_mode_new == "A" & week_index <= 454, absorb(year) vce(cluster week_index)
eststo l1tg: reghdfe ln_filing ann_new1 pre_imp3 pre_imp4 pre_imp5 pre_imp6 imp ff_domestic a_ffdomestic_new1 pi_ffdomestic3 pi_ffdomestic4 pi_ffdomestic5 pi_ffdomestic6 i_ffdomestic lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom if row_mode_new == "G" & week_index <= 454, absorb(year) vce(cluster week_index)	
eststo l1th: reghdfe ln_filing ann_new1 pre_imp3 pre_imp4 pre_imp5 pre_imp6 imp ff_domestic a_ffdomestic_new1 pi_ffdomestic3 pi_ffdomestic4 pi_ffdomestic5 pi_ffdomestic6 i_ffdomestic lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom if row_mode_new == "H" & week_index <= 454, absorb(year) vce(cluster week_index)	
eststo l1ta: reghdfe ln_filing ann_new1 pre_imp3 pre_imp4 pre_imp5 pre_imp6 imp ff_domestic a_ffdomestic_new1 pi_ffdomestic3 pi_ffdomestic4 pi_ffdomestic5 pi_ffdomestic6 i_ffdomestic lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom if row_mode_new == "A" & week_index <= 454, absorb(year) vce(cluster week_index)	

** Mean of Dep. Var.
sum filing_n ln_filing if row_mode_new == "G" & week_index <= 454
sum filing_n ln_filing if row_mode_new == "H" & week_index <= 454
sum filing_n ln_filing if row_mode_new == "A" & week_index <= 454



***************************
**#Number of Claims
***************************
use "$root\survival_anlys_data.dta", clear
replace prior_nation = "UNITED STATES OF AMERICA" if prior_nation == ""
gen d_aban = 0
	replace d_aban = 1 if event == 3
merge 1:1 application_number using "$root\patex_app_claims_20260720.dta"
rename _merge merge_appclm
drop if merge_appclm == 2
merge m:1 week_index using "$root\aia_shifting_monthidx.dta"
drop if _merge == 2
rename _merge merge_monidx
replace lag9_shiftmonthidx_sum_100 = 0 if lag9_shiftmonthidx_sum_100 == .
gen lag9_shftmonidx100_dom = lag9_shiftmonthidx_sum_100*ff_domestic
gen lag9_shftmonidx100_small = lag9_shiftmonthidx_sum_100*small
gen lag9_shftmonidx100_dom_small = lag9_shiftmonthidx_sum_100*ff_domestic*small
gen bill = 0
	replace bill = 1 if week_index >= -106 & week_index <= -79
gen bill_ffdomestic = bill*ff_domestic
gen bill_small = bill*small
gen bill_triple = bill*ff_domestic*small

** Alternative baseline	
eststo m1b: reghdfe num_app_claims bill ann_new1 pre_imp3 pre_imp4 pre_imp5 pre_imp6 imp ff_domestic bill_ffdomestic a_ffdomestic_new1 pi_ffdomestic3 pi_ffdomestic4 pi_ffdomestic5 pi_ffdomestic6 i_ffdomestic lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom if week_index <= 454, absorb(year) vce(cluster week_index)	
eststo m2b: reghdfe num_app_claims bill ann_new1 pre_imp3 pre_imp4 pre_imp5 pre_imp6 imp ff_domestic small ffdomestic_small bill_ffdomestic bill_small bill_triple a_ffdomestic_new1 a_small_new1 a_triple_new1 pi_ffdomestic3 pi_small3 pi_triple3 pi_ffdomestic4 pi_small4 pi_triple4 pi_ffdomestic5 pi_small5 pi_triple5 pi_ffdomestic6 pi_small6 pi_triple6 i_ffdomestic i_small i_triple lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom lag9_shftmonidx100_small lag9_shftmonidx100_dom_small if week_index <= 454, absorb(year) vce(cluster week_index)

** Alternative control group
eststo m1j: reghdfe num_app_claims ann_new1 pre_imp3 pre_imp4 pre_imp5 pre_imp6 imp ff_domestic a_ffdomestic_new1 pi_ffdomestic3 pi_ffdomestic4 pi_ffdomestic5 pi_ffdomestic6 i_ffdomestic lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom if inlist(prior_nation, "UNITED STATES OF AMERICA","JAPAN") & week_index <= 454, absorb(year) vce(cluster week_index)
eststo m2j: reghdfe num_app_claims ann_new1 pre_imp3 pre_imp4 pre_imp5 pre_imp6 imp ff_domestic small ffdomestic_small a_ffdomestic_new1 a_small_new1 a_triple_new1 pi_ffdomestic3 pi_small3 pi_triple3 pi_ffdomestic4 pi_small4 pi_triple4 pi_ffdomestic5 pi_small5 pi_triple5 pi_ffdomestic6 pi_small6 pi_triple6 i_ffdomestic i_small i_triple lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom lag9_shftmonidx100_small lag9_shftmonidx100_dom_small if inlist(prior_nation, "UNITED STATES OF AMERICA","JAPAN") & week_index <= 454, absorb(year) vce(cluster week_index)

** By technology sector
eststo m1tg: reghdfe num_app_claims ann_new1 pre_imp3 pre_imp4 pre_imp5 pre_imp6 imp ff_domestic a_ffdomestic_new1 pi_ffdomestic3 pi_ffdomestic4 pi_ffdomestic5 pi_ffdomestic6 i_ffdomestic lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom if row_mode_new == "G" & week_index <= 454, absorb(year) vce(cluster week_index)	
eststo m1th: reghdfe num_app_claims ann_new1 pre_imp3 pre_imp4 pre_imp5 pre_imp6 imp ff_domestic a_ffdomestic_new1 pi_ffdomestic3 pi_ffdomestic4 pi_ffdomestic5 pi_ffdomestic6 i_ffdomestic lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom if row_mode_new == "H" & week_index <= 454, absorb(year) vce(cluster week_index)	
eststo m1ta: reghdfe num_app_claims ann_new1 pre_imp3 pre_imp4 pre_imp5 pre_imp6 imp ff_domestic a_ffdomestic_new1 pi_ffdomestic3 pi_ffdomestic4 pi_ffdomestic5 pi_ffdomestic6 i_ffdomestic lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom if row_mode_new == "A" & week_index <= 454, absorb(year) vce(cluster week_index)	
eststo m2tg: reghdfe num_app_claims ann_new1 pre_imp3 pre_imp4 pre_imp5 pre_imp6 imp ff_domestic small ffdomestic_small a_ffdomestic_new1 a_small_new1 a_triple_new1 pi_ffdomestic3 pi_small3 pi_triple3 pi_ffdomestic4 pi_small4 pi_triple4 pi_ffdomestic5 pi_small5 pi_triple5 pi_ffdomestic6 pi_small6 pi_triple6 i_ffdomestic i_small i_triple lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom lag9_shftmonidx100_small lag9_shftmonidx100_dom_small if row_mode_new == "G" & week_index <= 454, absorb(year) vce(cluster week_index)
eststo m2th: reghdfe num_app_claims ann_new1 pre_imp3 pre_imp4 pre_imp5 pre_imp6 imp ff_domestic small ffdomestic_small  a_ffdomestic_new1 a_small_new1 a_triple_new1 pi_ffdomestic3 pi_small3 pi_triple3 pi_ffdomestic4 pi_small4 pi_triple4 pi_ffdomestic5 pi_small5 pi_triple5 pi_ffdomestic6 pi_small6 pi_triple6 i_ffdomestic i_small i_triple lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom lag9_shftmonidx100_small lag9_shftmonidx100_dom_small if row_mode_new == "H" & week_index <= 454, absorb(year) vce(cluster week_index)
eststo m2ta: reghdfe num_app_claims ann_new1 pre_imp3 pre_imp4 pre_imp5 pre_imp6 imp ff_domestic small ffdomestic_small  a_ffdomestic_new1 a_small_new1 a_triple_new1 pi_ffdomestic3 pi_small3 pi_triple3 pi_ffdomestic4 pi_small4 pi_triple4 pi_ffdomestic5 pi_small5 pi_triple5 pi_ffdomestic6 pi_small6 pi_triple6 i_ffdomestic i_small i_triple lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom lag9_shftmonidx100_small lag9_shftmonidx100_dom_small if row_mode_new == "A" & week_index <= 454, absorb(year) vce(cluster week_index)

** Mean Dep. Var.	
sum num_app_claims if inlist(prior_nation, "UNITED STATES OF AMERICA","JAPAN") & week_index <= 454
sum num_app_claims if row_mode_new == "G" & week_index <= 454
sum num_app_claims if row_mode_new == "H" & week_index <= 454
sum num_app_claims if row_mode_new == "A" & week_index <= 454

***************************
**#Application Abandonment
***************************
**LPM
** Alternative baseline
eststo a1b: reghdfe d_aban bill ann_new1 pre_imp3 pre_imp4 pre_imp5 pre_imp6 imp ff_domestic bill_ffdomestic a_ffdomestic_new1 pi_ffdomestic3 pi_ffdomestic4 pi_ffdomestic5 pi_ffdomestic6 i_ffdomestic lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom if week_index <= 454, absorb(year) vce(cluster week_index)
eststo a2b: reghdfe d_aban bill ann_new1 pre_imp3 pre_imp4 pre_imp5 pre_imp6 imp ff_domestic small ffdomestic_small bill_ffdomestic bill_small bill_triple a_ffdomestic_new1 a_small_new1 a_triple_new1 pi_ffdomestic3 pi_small3 pi_triple3 pi_ffdomestic4 pi_small4 pi_triple4 pi_ffdomestic5 pi_small5 pi_triple5 pi_ffdomestic6 pi_small6 pi_triple6 i_ffdomestic i_small i_triple lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom lag9_shftmonidx100_small lag9_shftmonidx100_dom_small if week_index <= 454, absorb(year) vce(cluster week_index)

** Alternative control group
eststo a1j: reghdfe d_aban ann_new1 pre_imp3 pre_imp4 pre_imp5 pre_imp6 imp ff_domestic a_ffdomestic_new1 pi_ffdomestic3 pi_ffdomestic4 pi_ffdomestic5 pi_ffdomestic6 i_ffdomestic lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom if inlist(prior_nation, "UNITED STATES OF AMERICA","JAPAN") & week_index <= 454, absorb(year) vce(cluster week_index)	
eststo a2j: reghdfe d_aban ann_new1 pre_imp3 pre_imp4 pre_imp5 pre_imp6 imp ff_domestic small ffdomestic_small a_ffdomestic_new1 a_small_new1 a_triple_new1 pi_ffdomestic3 pi_small3 pi_triple3 pi_ffdomestic4 pi_small4 pi_triple4 pi_ffdomestic5 pi_small5 pi_triple5 pi_ffdomestic6 pi_small6 pi_triple6 i_ffdomestic i_small i_triple lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom lag9_shftmonidx100_small lag9_shftmonidx100_dom_small if inlist(prior_nation, "UNITED STATES OF AMERICA","JAPAN") & week_index <= 454, absorb(year) vce(cluster week_index)

** By technology sector	
eststo a1tg: reghdfe d_aban ann_new1 pre_imp3 pre_imp4 pre_imp5 pre_imp6 imp ff_domestic a_ffdomestic_new1 pi_ffdomestic3 pi_ffdomestic4 pi_ffdomestic5 pi_ffdomestic6 i_ffdomestic lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom if row_mode_new == "G" & week_index <= 454, absorb(year) vce(cluster week_index)	
eststo a1th: reghdfe d_aban ann_new1 pre_imp3 pre_imp4 pre_imp5 pre_imp6 imp ff_domestic a_ffdomestic_new1 pi_ffdomestic3 pi_ffdomestic4 pi_ffdomestic5 pi_ffdomestic6 i_ffdomestic lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom if row_mode_new == "H" & week_index <= 454, absorb(year) vce(cluster week_index)	
eststo a1ta: reghdfe d_aban ann_new1 pre_imp3 pre_imp4 pre_imp5 pre_imp6 imp ff_domestic a_ffdomestic_new1 pi_ffdomestic3 pi_ffdomestic4 pi_ffdomestic5 pi_ffdomestic6 i_ffdomestic lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom if row_mode_new == "A" & week_index <= 454, absorb(year) vce(cluster week_index)
eststo a2tg: reghdfe d_aban ann_new1 pre_imp3 pre_imp4 pre_imp5 pre_imp6 imp ff_domestic small ffdomestic_small a_ffdomestic_new1 a_small_new1 a_triple_new1 pi_ffdomestic3 pi_small3 pi_triple3 pi_ffdomestic4 pi_small4 pi_triple4 pi_ffdomestic5 pi_small5 pi_triple5 pi_ffdomestic6 pi_small6 pi_triple6 i_ffdomestic i_small i_triple lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom lag9_shftmonidx100_small lag9_shftmonidx100_dom_small if row_mode_new == "G" & week_index <= 454, absorb(year) vce(cluster week_index)
eststo a2th: reghdfe d_aban ann_new1 pre_imp3 pre_imp4 pre_imp5 pre_imp6 imp ff_domestic small ffdomestic_small  a_ffdomestic_new1 a_small_new1 a_triple_new1 pi_ffdomestic3 pi_small3 pi_triple3 pi_ffdomestic4 pi_small4 pi_triple4 pi_ffdomestic5 pi_small5 pi_triple5 pi_ffdomestic6 pi_small6 pi_triple6 i_ffdomestic i_small i_triple lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom lag9_shftmonidx100_small lag9_shftmonidx100_dom_small if row_mode_new == "H" & week_index <= 454, absorb(year) vce(cluster week_index)
eststo a2ta: reghdfe d_aban ann_new1 pre_imp3 pre_imp4 pre_imp5 pre_imp6 imp ff_domestic small ffdomestic_small  a_ffdomestic_new1 a_small_new1 a_triple_new1 pi_ffdomestic3 pi_small3 pi_triple3 pi_ffdomestic4 pi_small4 pi_triple4 pi_ffdomestic5 pi_small5 pi_triple5 pi_ffdomestic6 pi_small6 pi_triple6 i_ffdomestic i_small i_triple lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom lag9_shftmonidx100_small lag9_shftmonidx100_dom_small if row_mode_new == "A" & week_index <= 454, absorb(year) vce(cluster week_index)

**Cox
/*stset survival_week1, failure(event == 3)
stcox bill ann_new1 pre_imp3 pre_imp4 pre_imp5 pre_imp6 imp ff_domestic bill_ffdomestic a_ffdomestic_new1 pi_ffdomestic3 pi_ffdomestic4 pi_ffdomestic5 pi_ffdomestic6 i_ffdomestic lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom i.year if week_index <= 454, vce(cluster week_index)
stcox bill ann_new1 pre_imp3 pre_imp4 pre_imp5 pre_imp6 imp ff_domestic small ffdomestic_small bill_ffdomestic bill_small bill_triple a_ffdomestic_new1 a_small_new1 a_triple_new1 pi_ffdomestic3 pi_small3 pi_triple3 pi_ffdomestic4 pi_small4 pi_triple4 pi_ffdomestic5 pi_small5 pi_triple5 pi_ffdomestic6 pi_small6 pi_triple6 i_ffdomestic i_small i_triple lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom lag9_shftmonidx100_small lag9_shftmonidx100_dom_small i.year if week_index <= 454, vce(cluster week_index)

stcox ann_new1 pre_imp3 pre_imp4 pre_imp5 pre_imp6 imp ff_domestic a_ffdomestic_new1 pi_ffdomestic3 pi_ffdomestic4 pi_ffdomestic5 pi_ffdomestic6 i_ffdomestic lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom i.year if inlist(prior_nation, "UNITED STATES OF AMERICA","JAPAN") & week_index <= 454, vce(cluster week_index)
stcox ann_new1 pre_imp3 pre_imp4 pre_imp5 pre_imp6 imp ff_domestic small ffdomestic_small a_ffdomestic_new1 a_small_new1 a_triple_new1 pi_ffdomestic3 pi_small3 pi_triple3 pi_ffdomestic4 pi_small4 pi_triple4 pi_ffdomestic5 pi_small5 pi_triple5 pi_ffdomestic6 pi_small6 pi_triple6 i_ffdomestic i_small i_triple lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom lag9_shftmonidx100_small lag9_shftmonidx100_dom_small i.year if inlist(prior_nation, "UNITED STATES OF AMERICA","JAPAN") & week_index <= 454, vce(cluster week_index)

stcox ann_new1 pre_imp3 pre_imp4 pre_imp5 pre_imp6 imp ff_domestic a_ffdomestic_new1 pi_ffdomestic3 pi_ffdomestic4 pi_ffdomestic5 pi_ffdomestic6 i_ffdomestic lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom i.year if row_mode_new == "G" & week_index <= 454, vce(cluster week_index)
stcox ann_new1 pre_imp3 pre_imp4 pre_imp5 pre_imp6 imp ff_domestic a_ffdomestic_new1 pi_ffdomestic3 pi_ffdomestic4 pi_ffdomestic5 pi_ffdomestic6 i_ffdomestic lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom i.year if row_mode_new == "H" & week_index <= 454, vce(cluster week_index)
stcox ann_new1 pre_imp3 pre_imp4 pre_imp5 pre_imp6 imp ff_domestic a_ffdomestic_new1 pi_ffdomestic3 pi_ffdomestic4 pi_ffdomestic5 pi_ffdomestic6 i_ffdomestic lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom i.year if row_mode_new == "A" & week_index <= 454, vce(cluster week_index)
stcox ann_new1 pre_imp3 pre_imp4 pre_imp5 pre_imp6 imp ff_domestic small ffdomestic_small a_ffdomestic_new1 a_small_new1 a_triple_new1 pi_ffdomestic3 pi_small3 pi_triple3 pi_ffdomestic4 pi_small4 pi_triple4 pi_ffdomestic5 pi_small5 pi_triple5 pi_ffdomestic6 pi_small6 pi_triple6 i_ffdomestic i_small i_triple lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom lag9_shftmonidx100_small lag9_shftmonidx100_dom_small i.year if row_mode_new == "G" & week_index <= 454, vce(cluster week_index)
stcox ann_new1 pre_imp3 pre_imp4 pre_imp5 pre_imp6 imp ff_domestic small ffdomestic_small a_ffdomestic_new1 a_small_new1 a_triple_new1 pi_ffdomestic3 pi_small3 pi_triple3 pi_ffdomestic4 pi_small4 pi_triple4 pi_ffdomestic5 pi_small5 pi_triple5 pi_ffdomestic6 pi_small6 pi_triple6 i_ffdomestic i_small i_triple lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom lag9_shftmonidx100_small lag9_shftmonidx100_dom_small i.year if row_mode_new == "H" & week_index <= 454, vce(cluster week_index)
stcox ann_new1 pre_imp3 pre_imp4 pre_imp5 pre_imp6 imp ff_domestic small ffdomestic_small a_ffdomestic_new1 a_small_new1 a_triple_new1 pi_ffdomestic3 pi_small3 pi_triple3 pi_ffdomestic4 pi_small4 pi_triple4 pi_ffdomestic5 pi_small5 pi_triple5 pi_ffdomestic6 pi_small6 pi_triple6 i_ffdomestic i_small i_triple lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom lag9_shftmonidx100_small lag9_shftmonidx100_dom_small i.year if row_mode_new == "A" & week_index <= 454, vce(cluster week_index)*/

** Mean Dep. Var.	
sum d_aban if inlist(prior_nation, "UNITED STATES OF AMERICA","JAPAN") & week_index <= 454
sum d_aban if row_mode_new == "G" & week_index <= 454
sum d_aban if row_mode_new == "H" & week_index <= 454
sum d_aban if row_mode_new == "A" & week_index <= 454

***************************
**#2-year forward citations
***************************
use "$root\patview_patlevel.dta", clear
replace prior_nation = "UNITED STATES OF AMERICA" if prior_nation == ""
gen bill = 0
	replace bill = 1 if week_index >= -106 & week_index <= -79
gen bill_ffdomestic = bill*ff_domestic
gen bill_small = bill*small
gen bill_triple = bill*ff_domestic*small
merge m:1 week_index using "$root\aia_shifting_monthidx.dta"
drop if _merge == 2
rename _merge merge_monidx
replace lag9_shiftmonthidx_sum_100 = 0 if lag9_shiftmonthidx_sum_100 == .
gen lag9_shftmonidx100_dom = lag9_shiftmonthidx_sum_100*ff_domestic
gen lag9_shftmonidx100_small = lag9_shiftmonthidx_sum_100*small
gen lag9_shftmonidx100_dom_small = lag9_shiftmonthidx_sum_100*ff_domestic*small

** Mean of Dep. Var.
sum ihs_cite0 if inlist(prior_nation, "UNITED STATES OF AMERICA","JAPAN") & week_index <= 454 & firm_id != .
sum ihs_cite0 if max_cpcclass0 == "G" & week_index <= 454 & firm_id !=.
sum ihs_cite0 if max_cpcclass0 == "H" & week_index <= 454 & firm_id !=.
sum ihs_cite0 if max_cpcclass0 == "A" & week_index <= 454 & firm_id !=.

** Alternative baseline
eststo c1b: reghdfe ihs_cite0 bill ann_new1 pre_imp3 pre_imp4 pre_imp5 pre_imp6 imp ff_domestic bill_ffdomestic a_ffdomestic_new1 pi_ffdomestic3 pi_ffdomestic4 pi_ffdomestic5 pi_ffdomestic6 i_ffdomestic lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom if week_index <= 454, absorb(year firm_id) vce(cluster week_index firm_id)	

eststo c2b: reghdfe ihs_cite0 bill ann_new1 pre_imp3 pre_imp4 pre_imp5 pre_imp6 imp ff_domestic small ffdomestic_small bill_ffdomestic bill_small bill_triple a_ffdomestic_new1 a_small_new1 a_triple_new1 pi_ffdomestic3 pi_small3 pi_triple3 pi_ffdomestic4 pi_small4 pi_triple4 pi_ffdomestic5 pi_small5 pi_triple5 pi_ffdomestic6 pi_small6 pi_triple6 i_ffdomestic i_small i_triple lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom lag9_shftmonidx100_small lag9_shftmonidx100_dom_small if week_index <= 454, absorb(year firm_id) vce(cluster week_index firm_id)

** Alternative control group	
eststo c1j: reghdfe ihs_cite0 ann_new1 pre_imp3 pre_imp4 pre_imp5 pre_imp6 imp ff_domestic a_ffdomestic_new1 pi_ffdomestic3 pi_ffdomestic4 pi_ffdomestic5 pi_ffdomestic6 i_ffdomestic lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom if inlist(prior_nation, "UNITED STATES OF AMERICA","JAPAN") & week_index <= 454, absorb(year firm_id) vce(cluster week_index firm_id)		
	
eststo c2j: reghdfe ihs_cite0 ann_new1 pre_imp3 pre_imp4 pre_imp5 pre_imp6 imp ff_domestic small ffdomestic_small a_ffdomestic_new1 a_small_new1 a_triple_new1 pi_ffdomestic3 pi_small3 pi_triple3 pi_ffdomestic4 pi_small4 pi_triple4 pi_ffdomestic5 pi_small5 pi_triple5 pi_ffdomestic6 pi_small6 pi_triple6 i_ffdomestic i_small i_triple lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom lag9_shftmonidx100_small lag9_shftmonidx100_dom_small if inlist(prior_nation, "UNITED STATES OF AMERICA","JAPAN") & week_index <= 454, absorb(year firm_id) vce(cluster week_index firm_id)

** By technology sector	
eststo c1tg: reghdfe ihs_cite0 ann_new1 pre_imp3 pre_imp4 pre_imp5 pre_imp6 imp ff_domestic a_ffdomestic_new1 pi_ffdomestic3 pi_ffdomestic4 pi_ffdomestic5 pi_ffdomestic6 i_ffdomestic lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom if max_cpcclass0 == "G" & week_index <= 454, absorb(year firm_id) vce(cluster week_index firm_id)	
eststo c1th: reghdfe ihs_cite0 ann_new1 pre_imp3 pre_imp4 pre_imp5 pre_imp6 imp ff_domestic a_ffdomestic_new1 pi_ffdomestic3 pi_ffdomestic4 pi_ffdomestic5 pi_ffdomestic6 i_ffdomestic lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom if max_cpcclass0 == "H" & week_index <= 454, absorb(year firm_id) vce(cluster week_index firm_id)	
eststo c1ta: reghdfe ihs_cite0 ann_new1 pre_imp3 pre_imp4 pre_imp5 pre_imp6 imp ff_domestic a_ffdomestic_new1 pi_ffdomestic3 pi_ffdomestic4 pi_ffdomestic5 pi_ffdomestic6 i_ffdomestic lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom if max_cpcclass0 == "A" & week_index <= 454, absorb(year firm_id) vce(cluster week_index firm_id)
	
eststo c2tg: reghdfe ihs_cite0 ann_new1 pre_imp3 pre_imp4 pre_imp5 pre_imp6 imp ff_domestic small ffdomestic_small a_ffdomestic_new1 a_small_new1 a_triple_new1 pi_ffdomestic3 pi_small3 pi_triple3 pi_ffdomestic4 pi_small4 pi_triple4 pi_ffdomestic5 pi_small5 pi_triple5 pi_ffdomestic6 pi_small6 pi_triple6 i_ffdomestic i_small i_triple lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom lag9_shftmonidx100_small lag9_shftmonidx100_dom_small if max_cpcclass0 == "G" & week_index <= 454, absorb(year firm_id) vce(cluster week_index firm_id)
eststo c2th: reghdfe ihs_cite0 ann_new1 pre_imp3 pre_imp4 pre_imp5 pre_imp6 imp ff_domestic small ffdomestic_small  a_ffdomestic_new1 a_small_new1 a_triple_new1 pi_ffdomestic3 pi_small3 pi_triple3 pi_ffdomestic4 pi_small4 pi_triple4 pi_ffdomestic5 pi_small5 pi_triple5 pi_ffdomestic6 pi_small6 pi_triple6 i_ffdomestic i_small i_triple lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom lag9_shftmonidx100_small lag9_shftmonidx100_dom_small if max_cpcclass0 == "H" & week_index <= 454, absorb(year firm_id) vce(cluster week_index firm_id)
eststo c2ta: reghdfe ihs_cite0 ann_new1 pre_imp3 pre_imp4 pre_imp5 pre_imp6 imp ff_domestic small ffdomestic_small  a_ffdomestic_new1 a_small_new1 a_triple_new1 pi_ffdomestic3 pi_small3 pi_triple3 pi_ffdomestic4 pi_small4 pi_triple4 pi_ffdomestic5 pi_small5 pi_triple5 pi_ffdomestic6 pi_small6 pi_triple6 i_ffdomestic i_small i_triple lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom lag9_shftmonidx100_small lag9_shftmonidx100_dom_small if max_cpcclass0 == "A" & week_index <= 454, absorb(year firm_id) vce(cluster week_index firm_id)

********************************************************************************
* Note: 1. The "Mean of Dep. Var." reported in Tables A.1.-A.8. is not exported 
*		automatically within esttab. Please refer to the "** Mean of Dep. Var." under 
* 		each respective outcome's code block to verify these values.
*
* 		2. Because Cox PH model results (stcox) cannot be exported directly via 
*		esttab, the estimates reported in Tables A.1.-A.4. & A.7.-A.8. are manually
*		transcribed from the Stata output window.
* 		Please refer to the "**Cox" subsection under "** #Application abandonment" 
* 		to verify these results.
********************************************************************************

**# Table A.1.
esttab f1b l1b m1b a1b c1b using "$root\tableA1.csv", ///
    replace ///
    se star(* 0.1 ** 0.05 *** 0.01) ///
    b(3) se(3) ///
	mtitles("Number of Filings" "Log of Filings" "Number of Claims" "Aban. Prob." "Citations") ///
    stats(N r2_a, labels("Observations" "R-squared"))
	
**# Table A.2.
esttab f2b l2b m2b a2b c2b using "$root\tableA2.csv", ///
    replace ///
    se star(* 0.1 ** 0.05 *** 0.01) ///
    b(3) se(3) ///
	mtitles("Number of Filings" "Log of Filings" "Number of Claims" "Aban. Prob." "Citations") ///
    stats(N r2_a, labels("Observations" "R-squared"))
	
**# Table A.3.
esttab f1j l1j m1j a1j c1j using "$root\tableA3.csv", ///
    replace ///
    se star(* 0.1 ** 0.05 *** 0.01) ///
    b(3) se(3) ///
	mtitles("Number of Filings" "Log of Filings" "Number of Claims" "Aban. Prob." "Citations") ///
    stats(N r2_a, labels("Observations" "R-squared"))
	
**# Table A.4.
esttab f2j l2j m2j a2j c2j using "$root\tableA4.csv", ///
    replace ///
    se star(* 0.1 ** 0.05 *** 0.01) ///
    b(3) se(3) ///
	mtitles("Number of Filings" "Log of Filings" "Number of Claims" "Aban. Prob." "Citations") ///
    stats(N r2_a, labels("Observations" "R-squared"))	
	
**# Table A.5.
esttab f1tg f1th f1ta l1tg l1th l1ta m1tg m1th m1ta using "$root\tableA5.csv", ///
    replace ///
    se star(* 0.1 ** 0.05 *** 0.01) ///
    b(3) se(3) ///
	mtitles("Number of Filings Physics" "Number of Filings Electricity" "Number of Filings Hum. Necess." "Log of Filings Physics" "Log of Filings Electricity" "Log of Filings Hum. Necess." "Number of Claims Physics" "Number of Claims Electricity" "Number of Claims Hum. Necess.") ///
    stats(N r2_a, labels("Observations" "R-squared"))
	
**# Table A.6.
esttab a1tg a1th a1ta c1tg c1th c1ta using "$root\tableA6.csv", ///
    replace ///
    se star(* 0.1 ** 0.05 *** 0.01) ///
    b(3) se(3) ///
	mtitles("Application Abandonment (Prob.) Physics" "Application Abandonment (Prob.) Electricity" "Application Abandonment (Prob.) Hum. Necess." "Citations Physics" "Citations Electricity" "Citations Hum. Necess.") ///
    stats(N r2_a, labels("Observations" "R-squared"))
	
**# Table A.7.
esttab f2tg f2th f2ta l2tg l2th l2ta m2tg m2th m2ta using "$root\tableA7.csv", ///
    replace ///
    se star(* 0.1 ** 0.05 *** 0.01) ///
    b(3) se(3) ///
	mtitles("Number of Filings Physics" "Number of Filings Electricity" "Number of Filings Hum. Necess." "Log of Filings Physics" "Log of Filings Electricity" "Log of Filings Hum. Necess." "Number of Claims Physics" "Number of Claims Electricity" "Number of Claims Hum. Necess.") ///
    stats(N r2_a, labels("Observations" "R-squared"))
	
**# Table A.8.
esttab a2tg a2th a2ta c2tg c2th c2ta using "$root\tableA8.csv", ///
    replace ///
    se star(* 0.1 ** 0.05 *** 0.01) ///
    b(3) se(3) ///
	mtitles("Application Abandonment (Prob.) Physics" "Application Abandonment (Prob.) Electricity" "Application Abandonment (Prob.) Hum. Necess." "Citations Physics" "Citations Electricity" "Citations Hum. Necess.") ///
    stats(N r2_a, labels("Observations" "R-squared"))	
