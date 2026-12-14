clear all
set more off

* Check and install required packages
local packages ftools reghdfe estout coefplot

foreach pkg of local packages {
    capture which `pkg'
    if _rc != 0 {
        ssc install `pkg', replace
    }
}

* Compile Mata libraries for ftools and reghdfe
ftools, compile
reghdfe, compile

**Define the root directory (users should only modify this path)
global root "D:\PCR"

do "$root/01_figures.do"
do "$root/02_main_regressions.do"
do "$root/03_robustness.do"
