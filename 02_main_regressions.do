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
use "$root\survival_anlys_data.dta", clear
collapse (sum) filing_n, by(week_index ff_domestic small) /*3968*/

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

eststo f3:reghdfe filing_n ann_new1 pre_imp3 pre_imp4 pre_imp5 pre_imp6 imp ff_domestic small ffdomestic_small a_ffdomestic_new1 a_small_new1 a_triple_new1 pi_ffdomestic3 pi_small3 pi_triple3 pi_ffdomestic4 pi_small4 pi_triple4 pi_ffdomestic5 pi_small5 pi_triple5 pi_ffdomestic6 pi_small6 pi_triple6 i_ffdomestic i_small i_triple lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom lag9_shftmonidx100_small lag9_shftmonidx100_dom_small if week_index <= 454, absorb(year) vce(cluster week_index)
eststo l3:reghdfe ln_filing ann_new1 pre_imp3 pre_imp4 pre_imp5 pre_imp6 imp ff_domestic small ffdomestic_small a_ffdomestic_new1 a_small_new1 a_triple_new1 pi_ffdomestic3 pi_small3 pi_triple3 pi_ffdomestic4 pi_small4 pi_triple4 pi_ffdomestic5 pi_small5 pi_triple5 pi_ffdomestic6 pi_small6 pi_triple6 i_ffdomestic i_small i_triple lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom lag9_shftmonidx100_small lag9_shftmonidx100_dom_small if week_index <= 454, absorb(year) vce(cluster week_index)

** Mean of Dep. Var.
sum filing_n ln_filing if week_index <= 454

** Table 1: Descriptive Statistics - number & log of filings
gen d_timeperiod = 0
	replace d_timeperiod = 1 if week_index <= -79 						/*pre-announcement*/
	replace d_timeperiod = 2 if week_index >= -78 & week_index <= -1 	/*18 months*/
	replace d_timeperiod = 3 if week_index >= 0 	
sum filing_n if ff_domestic == 1 & week_index <= 454 & small == 1
sum filing_n if ff_domestic == 0 & week_index <= 454 & small == 1 
sum filing_n if d_timeperiod == 1 & ff_domestic == 1 & small == 1 
sum filing_n if d_timeperiod == 1 & ff_domestic == 0 & small == 1 
sum filing_n if d_timeperiod == 2 & ff_domestic == 1 & small == 1 
sum filing_n if d_timeperiod == 2 & ff_domestic == 0 & small == 1 
sum filing_n if d_timeperiod == 3 & ff_domestic == 1 & week_index <= 454 & small == 1 
sum filing_n if d_timeperiod == 3 & ff_domestic == 0 & week_index <= 454 & small == 1

collapse (sum) filing_n, by(week_index ff_domestic) /*1984*/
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

eststo f1:reghdfe filing_n ann_new2 imp ff_domestic a_ffdomestic_new2 i_ffdomestic lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom if week_index <= 454, absorb(year) vce(cluster week_index)
eststo f2:reghdfe filing_n ann_new1 pre_imp3 pre_imp4 pre_imp5 pre_imp6 imp ff_domestic a_ffdomestic_new1 pi_ffdomestic3 pi_ffdomestic4 pi_ffdomestic5 pi_ffdomestic6 i_ffdomestic lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom if week_index <= 454, absorb(year) vce(cluster week_index)
eststo l1:reghdfe ln_filing ann_new2 imp ff_domestic a_ffdomestic_new2 i_ffdomestic lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom if week_index <= 454, absorb(year) vce(cluster week_index)
eststo l2:reghdfe ln_filing ann_new1 pre_imp3 pre_imp4 pre_imp5 pre_imp6 imp ff_domestic a_ffdomestic_new1 pi_ffdomestic3 pi_ffdomestic4 pi_ffdomestic5 pi_ffdomestic6 i_ffdomestic lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom if week_index <= 454, absorb(year) vce(cluster week_index)

** Mean of Dep. Var.
sum filing_n ln_filing if week_index <= 454

**  Table 1: Descriptive Statistics - number & log of filings
gen d_timeperiod = 0
	replace d_timeperiod = 1 if week_index <= -79 						/*pre-announcement*/
	replace d_timeperiod = 2 if week_index >= -78 & week_index <= -1 	/*18 months*/
	replace d_timeperiod = 3 if week_index >= 0 	
sum filing_n if ff_domestic == 1 & week_index <= 454 
sum filing_n if ff_domestic == 0 & week_index <= 454 
sum filing_n if d_timeperiod == 1 & ff_domestic == 1 
sum filing_n if d_timeperiod == 1 & ff_domestic == 0 
sum filing_n if d_timeperiod == 2 & ff_domestic == 1 
sum filing_n if d_timeperiod == 2 & ff_domestic == 0 
sum filing_n if d_timeperiod == 3 & ff_domestic == 1 & week_index <= 454 
sum filing_n if d_timeperiod == 3 & ff_domestic == 0 & week_index <= 454 

***************************
**#Number of Claims
***************************
use "$root\survival_anlys_data.dta", clear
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

eststo m1: reghdfe num_app_claims ann_new2 imp ff_domestic a_ffdomestic_new2 i_ffdomestic lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom if week_index <= 454, absorb(year) vce(cluster week_index)
eststo m2: reghdfe num_app_claims ann_new1 pre_imp3 pre_imp4 pre_imp5 pre_imp6 imp ff_domestic a_ffdomestic_new1 pi_ffdomestic3 pi_ffdomestic4 pi_ffdomestic5 pi_ffdomestic6 i_ffdomestic lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom if week_index <= 454, absorb(year) vce(cluster week_index)
eststo m3:reghdfe num_app_claims ann_new1 pre_imp3 pre_imp4 pre_imp5 pre_imp6 imp ff_domestic small ffdomestic_small a_ffdomestic_new1 a_small_new1 a_triple_new1 pi_ffdomestic3 pi_small3 pi_triple3 pi_ffdomestic4 pi_small4 pi_triple4 pi_ffdomestic5 pi_small5 pi_triple5 pi_ffdomestic6 pi_small6 pi_triple6 i_ffdomestic i_small i_triple lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom lag9_shftmonidx100_small lag9_shftmonidx100_dom_small if week_index <= 454, absorb(year) vce(cluster week_index)	

** Mean of Dep. Var.
sum num_app_claims if week_index <= 454

** Table 1: Descriptive Statistics - number of claims
gen d_timeperiod = 0
	replace d_timeperiod = 1 if week_index <= -79 						/*pre-announcement*/
	replace d_timeperiod = 2 if week_index >= -78 & week_index <= -1 	/*18 months*/
	replace d_timeperiod = 3 if week_index >= 0 
	
sum num_app_claims if ff_domestic == 1 & week_index <= 454
sum num_app_claims if ff_domestic == 0 & week_index <= 454
sum num_app_claims if small == 1 & ff_domestic == 1 & week_index <= 454
sum num_app_claims if small == 1 & ff_domestic == 0 & week_index <= 454

sum num_app_claims if d_timeperiod == 1 & ff_domestic == 1
sum num_app_claims if d_timeperiod == 1 & ff_domestic == 0
sum num_app_claims if d_timeperiod == 1 & ff_domestic == 1 & small == 1
sum num_app_claims if d_timeperiod == 1 & ff_domestic == 0 & small == 1
sum num_app_claims if d_timeperiod == 2 & ff_domestic == 1
sum num_app_claims if d_timeperiod == 2 & ff_domestic == 0
sum num_app_claims if d_timeperiod == 2 & ff_domestic == 1 & small == 1
sum num_app_claims if d_timeperiod == 2 & ff_domestic == 0 & small == 1
sum num_app_claims if d_timeperiod == 3 & ff_domestic == 1 & week_index <= 454
sum num_app_claims if d_timeperiod == 3 & ff_domestic == 0 & week_index <= 454
sum num_app_claims if d_timeperiod == 3 & ff_domestic == 1 & small == 1 & week_index <= 454
sum num_app_claims if d_timeperiod == 3 & ff_domestic == 0 & small == 1 & week_index <= 454

***************************
**#Application abandonment
***************************
gen d_aban = 0
	replace d_aban = 1 if event == 3
**LPM
eststo a1: reghdfe d_aban ann_new2 imp ff_domestic a_ffdomestic_new2 i_ffdomestic lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom if week_index <= 454, absorb(year) vce(cluster week_index)
eststo a2: reghdfe d_aban ann_new1 pre_imp3 pre_imp4 pre_imp5 pre_imp6 imp ff_domestic a_ffdomestic_new1 pi_ffdomestic3 pi_ffdomestic4 pi_ffdomestic5 pi_ffdomestic6 i_ffdomestic lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom if week_index <= 454, absorb(year) vce(cluster week_index)
eststo a3: reghdfe d_aban ann_new1 pre_imp3 pre_imp4 pre_imp5 pre_imp6 imp ff_domestic small ffdomestic_small a_ffdomestic_new1 a_small_new1 a_triple_new1 pi_ffdomestic3 pi_small3 pi_triple3 pi_ffdomestic4 pi_small4 pi_triple4 pi_ffdomestic5 pi_small5 pi_triple5 pi_ffdomestic6 pi_small6 pi_triple6 i_ffdomestic i_small i_triple lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom lag9_shftmonidx100_small lag9_shftmonidx100_dom_small if week_index <= 454, absorb(year) vce(cluster week_index)

**Cox
/*stset survival_week1, failure(event == 3)
stcox ann_new1 pre_imp3 pre_imp4 pre_imp5 pre_imp6 imp ff_domestic a_ffdomestic_new1 pi_ffdomestic3 pi_ffdomestic4 pi_ffdomestic5 pi_ffdomestic6 i_ffdomestic lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom i.year if week_index <= 454, vce(cluster week_index)
stcox ann_new1 pre_imp3 pre_imp4 pre_imp5 pre_imp6 imp ff_domestic small ffdomestic_small a_ffdomestic_new1 a_small_new1 a_triple_new1 pi_ffdomestic3 pi_small3 pi_triple3 pi_ffdomestic4 pi_small4 pi_triple4 pi_ffdomestic5 pi_small5 pi_triple5 pi_ffdomestic6 pi_small6 pi_triple6 i_ffdomestic i_small i_triple lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom lag9_shftmonidx100_small lag9_shftmonidx100_dom_small i.year if week_index <= 454, vce(cluster week_index)*/	

** Mean of Dep. Var.
sum d_aban if week_index <= 454

**  Table 1: Descriptive Statistics - application abandonment	
sum d_aban if ff_domestic == 1 & week_index <= 454
sum d_aban if ff_domestic == 0 & week_index <= 454
sum d_aban if ff_domestic == 1 & week_index <= 454 & small == 1
sum d_aban if ff_domestic == 0 & week_index <= 454 & small == 1
sum d_aban if d_timeperiod == 1 & ff_domestic == 1
sum d_aban if d_timeperiod == 1 & ff_domestic == 0
sum d_aban if small == 1 & d_timeperiod == 1 & ff_domestic == 1
sum d_aban if small == 1 & d_timeperiod == 1 & ff_domestic == 0	
sum d_aban if d_timeperiod == 2 & ff_domestic == 1
sum d_aban if d_timeperiod == 2 & ff_domestic == 0
sum d_aban if small == 1 & d_timeperiod == 2 & ff_domestic == 1
sum d_aban if small == 1 & d_timeperiod == 2 & ff_domestic == 0	
sum d_aban if d_timeperiod == 3 & ff_domestic == 1 & week_index <= 454
sum d_aban if d_timeperiod == 3 & ff_domestic == 0 & week_index <= 454
sum d_aban if small == 1 & d_timeperiod == 3 & ff_domestic == 1 & week_index <= 454
sum d_aban if small == 1 & d_timeperiod == 3 & ff_domestic == 0 & week_index <= 454		

***************************
**#2-year forward citations
***************************
use "$root\patview_patlevel.dta", clear
merge m:1 week_index using "$root\aia_shifting_monthidx.dta"
drop if _merge == 2
rename _merge merge_monidx

replace lag9_shiftmonthidx_sum_100 = 0 if lag9_shiftmonthidx_sum_100 == .
gen lag9_shftmonidx100_dom = lag9_shiftmonthidx_sum_100*ff_domestic
gen lag9_shftmonidx100_small = lag9_shiftmonthidx_sum_100*small
gen lag9_shftmonidx100_dom_small = lag9_shiftmonthidx_sum_100*ff_domestic*small

eststo c1: reghdfe ihs_cite0 ann_new2 imp ff_domestic a_ffdomestic_new2 i_ffdomestic lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom if week_index <= 454, absorb(year firm_id) vce(cluster week_index firm_id)
eststo c2: reghdfe ihs_cite0 ann_new1 pre_imp3 pre_imp4 pre_imp5 pre_imp6 imp ff_domestic a_ffdomestic_new1 pi_ffdomestic3 pi_ffdomestic4 pi_ffdomestic5 pi_ffdomestic6 i_ffdomestic lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom if week_index <= 454, absorb(year firm_id) vce(cluster week_index firm_id)	
eststo c3:reghdfe ihs_cite0 ann_new1 pre_imp3 pre_imp4 pre_imp5 pre_imp6 imp ff_domestic small ffdomestic_small a_ffdomestic_new1 a_small_new1 a_triple_new1 pi_ffdomestic3 pi_small3 pi_triple3 pi_ffdomestic4 pi_small4 pi_triple4 pi_ffdomestic5 pi_small5 pi_triple5 pi_ffdomestic6 pi_small6 pi_triple6 i_ffdomestic i_small i_triple lag9_shiftmonthidx_sum_100 lag9_shftmonidx100_dom lag9_shftmonidx100_small lag9_shftmonidx100_dom_small if week_index <= 454, absorb(year firm_id) vce(cluster week_index firm_id)
	
** Mean of Dep. Var.
sum ihs_cite0 if week_index <= 454 & firm_id != .
	
** Table 1: Descriptive statistics - forward citations & number of granted patents
gen d_timeperiod = 0
	replace d_timeperiod = 1 if week_index <= -79 						/*pre-announcement*/
	replace d_timeperiod = 2 if week_index >= -78 & week_index <= -1 	/*18 months*/
	replace d_timeperiod = 3 if week_index >= 0 						/*post-implementation*/
sum cite_0 ihs_cite0 if ff_domestic == 1 & week_index <= 454
sum cite_0 ihs_cite0 if ff_domestic == 0 & week_index <= 454
sum cite_0 ihs_cite0 if d_timeperiod == 1 & ff_domestic == 1
sum cite_0 ihs_cite0 if d_timeperiod == 1 & ff_domestic == 0
sum cite_0 ihs_cite0 if d_timeperiod == 2 & ff_domestic == 1
sum cite_0 ihs_cite0 if d_timeperiod == 2 & ff_domestic == 0
sum cite_0 ihs_cite0 if d_timeperiod == 3 & ff_domestic == 1 & week_index <= 454
sum cite_0 ihs_cite0 if d_timeperiod == 3 & ff_domestic == 0 & week_index <= 454

collapse (sum) patent_n, by(week_index ff_domestic small)
gen d_timeperiod = 0
	replace d_timeperiod = 1 if week_index <= -79 						/*pre-announcement*/
	replace d_timeperiod = 2 if week_index >= -78 & week_index <= -1 	/*18 months*/
	replace d_timeperiod = 3 if week_index >= 0 						
sum patent_n if ff_domestic == 1 & week_index <= 454 & small == 1
sum patent_n if ff_domestic == 0 & week_index <= 454 & small == 1
sum patent_n if d_timeperiod == 1 & ff_domestic == 1 & small == 1
sum patent_n if d_timeperiod == 1 & ff_domestic == 0 & small == 1
sum patent_n if d_timeperiod == 2 & ff_domestic == 1 & small == 1
sum patent_n if d_timeperiod == 2 & ff_domestic == 0 & small == 1
sum patent_n if d_timeperiod == 3 & ff_domestic == 1 & week_index <= 454 & small == 1
sum patent_n if d_timeperiod == 3 & ff_domestic == 0 & week_index <= 454 & small == 1

collapse (sum) patent_n, by(week_index ff_domestic)
gen d_timeperiod = 0
	replace d_timeperiod = 1 if week_index <= -79 						/*pre-announcement*/
	replace d_timeperiod = 2 if week_index >= -78 & week_index <= -1 	/*18 months*/
	replace d_timeperiod = 3 if week_index >= 0 						
sum patent_n if ff_domestic == 1 & week_index <= 454 
sum patent_n if ff_domestic == 0 & week_index <= 454 
sum patent_n if d_timeperiod == 1 & ff_domestic == 1 
sum patent_n if d_timeperiod == 1 & ff_domestic == 0 
sum patent_n if d_timeperiod == 2 & ff_domestic == 1 
sum patent_n if d_timeperiod == 2 & ff_domestic == 0 
sum patent_n if d_timeperiod == 3 & ff_domestic == 1 & week_index <= 454 
sum patent_n if d_timeperiod == 3 & ff_domestic == 0 & week_index <= 454 

**# Table 1 Descriptive statistics 
********************************************************************************
* Note: Because each outcome variable is constructed at a different level of 
*       aggregation (e.g., weekly counts vs. application-level outcomes), 
*       the descriptive statistics in Table 1 are not generated in a single block.
*       Please refer to the "** Table 1: Descriptive statistics" section under each 
*       respective outcome's code block below:
*         - number & log of filings (Outcome: filing_n, ln_filing)
*         - number of claims (Outcome: num_app_claims)
*         - application abandonment (Outcome: d_aban)
*         - forward citations (Outcome: cite_0, ihs_cite0)
********************************************************************************

********************************************************************************
* Note: 1. The "Mean of Dep. Var." reported in Tables 2–5 is not exported automatically 
* 		within esttab. Please refer to the "** Mean of Dep. Var." under 
* 		each respective outcome's code block to verify these values.
*
* 		2. Because Cox PH model results (stcox) cannot be exported directly via 
*		esttab, the estimates reported in Tables 4–5 are manually transcribed from 
*		the Stata output window.
* 		Please refer to the "**Cox" subsection under "** #Application abandonment" 
* 		to verify these results.
********************************************************************************

**# Table 2 The impact of the AIA on Number of Filings, Log of Filings and Number of Claims
esttab f1 f2 l1 l2 m1 m2 using "$root\table2.csv", ///
    replace ///
    se star(* 0.1 ** 0.05 *** 0.01) ///
    b(3) se(3) ///
	mtitles("Number of Filings 3 stages" "Number of Filings 7 stages" "Log of Filings 3 stages" "Log of Filings 7 stages" "Number of Claims 3 stages" "Number of Claims 7 stages") ///
    stats(N r2_a, labels("Observations" "Adjusted R2"))	
	
**# Table 3 Firm-Size heterogeneity analysis of the AIA on Number of Filings, Log of Filings and Number of Claims
esttab f3 l3 m3 using "$root\table3.csv", ///
    replace ///
    se star(* 0.1 ** 0.05 *** 0.01) ///
    b(3) se(3) ///
	mtitles("Number of Filings" "Log of Filings" "Number of Claims") ///
    stats(N r2_a, labels("Observations" "Adjusted R2"))	
	
**# Table 4 The impact of the AIA on Application Abandonment and Two-Year Forward Citations
esttab a1 a2 c1 c2 using "$root\table4.csv", ///
    replace ///
    se star(* 0.1 ** 0.05 *** 0.01) ///
    b(5) se(5) ///
	mtitles("Aban 3 stages" "Aban 7 stages" "Citations 3 stages" "Citations 7 stages") ///
    stats(N r2_a, labels("Observations" "Adjusted R2"))	
	
**# Table 5	Firm-Size heterogeneity analysis of the AIA on Application Abandonment and Two-Year Forward Citations
esttab a3 c3 using "$root\table5.csv", ///
    replace ///
    se star(* 0.1 ** 0.05 *** 0.01) ///
    b(5) se(5) ///
	mtitles("Aban" "Citations") ///
    stats(N r2_a, labels("Observations" "Adjusted R2"))	
	
********************************************************************************
* Note: Tables 6–8 (robustness checks) in the main text report selected results 
* 		from the full robustness tables in the Appendix (Tables A.1–A.8).
* 		Please refer to "04_robustness.do" for the full regression specifications.
********************************************************************************
