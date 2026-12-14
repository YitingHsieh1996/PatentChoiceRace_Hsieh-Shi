# PatentChoiceRace_Hsieh-Shi
Authors: Yi-Ting Hsieh, Guanming Shi  
Journal: Journal of Economics & Management Strategy (JEMS)  
Date:  December 2026

1. Overview
This replication package contains the processed datasets and analysis scripts used to generate all tables and figures in "From a Choice to a Race: The America Invents Act and Strategic Patenting Behavior". 
Software Requirements: Stata 18
Required Packages: Stata: reghdfe, ftools, stset, stcox

2. Data Sources and Availability
All data used in this study are derived from publicly available domain resources, but some of them require registration. Due to the large file sizes of the raw datasets, we provide the cleaned, merged analysis dataset in this repository, along with instructions on how to obtain the raw data:

a. USPTO PatEx Database (March 2003 – November 2021)
Source: U.S. Patent and Trademark Office (USPTO) Patent Examination Research Dataset.
Variables used: Application ID, firm size dummy, filing date, first filing country, application status, CDC sector code, etc.
Access: https://www.uspto.gov/ip-policy/economic-research/research-datasets/patent-examination-research-dataset-public-pair

b. USPTO PatentsView Database (2003 – Present)
Source: USPTO PatentsView bulk data downloads.
Variables used: Application ID, patent ID, filing date, grant date, name of assignee, first filing country, CDC sector code, forward citations, etc.
Access: https://www.uspto.gov/ip-policy/economic-research/patentsview/data (Public with registration)

c. Patent Claims Research Dataset & USPTO Bulk Patent Application Full-Text Data
Source: USPTO Patent Claims Research Dataset & USPTO Bulk Data Patent Application Full-Text Data
Variables used: Application ID, Number of claims per application.
Access: Patent Claims Research Dataset https://www.uspto.gov/ip-policy/economic-research/research-datasets/patent-claims-research-dataset
USPTO Bulk Patent Application Full-Text Data https://data.uspto.gov/bulkdata/datasets/appxml?fileDataFromDate=2025-12-10&fileDataToDate=2026-12-10 (Public with registration)

d. Google Search Index (2006 – 2022)
Source: Google Trends.
Variables used: Monthly and weekly search index for the keyword `"America Invents Act"`.

3. Directory Structure
```text
├── README.md                     	This documentation file
├──survival_anlys_data.dta	       Application data for filing counts and application status. 
├──patex_app_claims_20260720.dta	Application data for claim counts
├──patview_patlevel.dta	       Granted patent data for forward citations
├──aia_shifting_monthidx.dta	Google search index data for control variables
├──aia_monthidx.dta	              Google search index data for descriptive figures	
├──00_master.do	              Master script: sets paths, and runs all scripts sequentially	
├──01_figures.do	              Generates Figures 1-3 & A.1.
├──02_main_regressions.do	       Generates Tables 1-5
└──03_robustness.do	              Generates Tables 6-8 & A.1.-A.8.

```
Note: All generated figures and tables are saved directly in this same root directory alongside the scripts and datasets (no separate subfolders are used).

Since some datasets are larger than 25 MB, we store them on Zenodo.
survival_anlys_data.dta : https://drive.google.com/file/d/1W9cDNk69kTEuUVuIObMToKDngwe9Nu1o/view?usp=drive_link
patex_app_claims_20260720.dta: https://drive.google.com/file/d/1PbhSqpQMBsAVegDHWVMRfrHfN-35hPbW/view?usp=sharing 
patview_patlevel.dta: https://drive.google.com/file/d/1POfYMBlfsf5tYi_wlKnhCVa-XLSmtbit/view?usp=sharing


4. Instructions for Replication
a.	Download the Repository: Download and extract all files into a local directory.
b.	Set the Working Directory: Open code/00_master.do and update the global path variable global root to match your local folder path.
c.	Install Dependencies: Ensure all required packages listed in Section 1 are installed.
d.	Run the Scripts: Run 00_master.do or run scripts 01 through 03 in sequential order. All tables and figures will be automatically exported to the output/ folder.

5. Mapping of Code to Tables and Figures
Paper Element	              Script File	                     Output File
Figures 1-3 & A.1.	       code/01_figures.do	              output/figure/
Tables 1-5	              code/02_main_regressions.do       	output/table/
Table 6-8 & A.1.-A.8.       code/03_robustness.do	       output/table/

6. Contact
For any questions regarding the data or code, please contact Yi-Ting Hsieh at yhsieh43@wisc.edu

