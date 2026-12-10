clear all
set more off

**Define the root directory (users should only modify this path)
global root "D:\PCR"


do "$root/code/01_figures.do"
do "$root/code/02_main_regressions.do"
do "$root/code/03_robustness.do"