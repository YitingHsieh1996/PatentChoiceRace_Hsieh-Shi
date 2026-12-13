clear all
set more off

**Define the root directory (users should only modify this path)
global root "D:\PCR"


do "$root/01_figures.do"
do "$root/02_main_regressions.do"
do "$root/03_robustness.do"
