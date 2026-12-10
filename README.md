# PatentChoiceRace_Hsieh-Shi
Authors: Yi-Ting Hsieh, Guanming Shi  
Journal: Journal of Economics & Management Strategy (JEMS)  
Date:  December 2026

1. Overview
This replication package contains the processed datasets and analysis scripts used to generate all tables and figures in "From a Choice to a Race: The America Invents Act and Strategic Patenting Behavior". 
Software Requirements: Stata 18
Required Packages: Stata: reghdfe, ftools, stset, stcox

2. Data Sources and Availability
All data used in this study are derived from publicly available domain resources. Due to the large file sizes of the raw datasets, we provide the cleaned, merged analysis dataset in this repository, along with instructions on how to obtain the raw data:

(1) USPTO PatEx Database (March 2003 – November 2021)
Source: U.S. Patent and Trademark Office (USPTO) Patent Examination Research Dataset.
Variables used: Application ID, firm size dummy, filing date, first filing country, application status, CDC sector code, etc.
(2) USPTO PatentsView Database (2003 – Present)
Source: USPTO PatentsView bulk data downloads.
Variables used: Application ID, patent ID, filing date, grant date, name of assignee, first filing country, CDC sector code, forward citations, etc.
(3) Patent Claims Research Dataset & USPTO Bulk Patent Application Full-Text Data
Source: USPTO Office of the Chief Economist (OCE) & USPTO Bulk Data Storage System.
Variables used: Application ID, Number of claims per application.
(4) Google Search Index (2006 – 2022)
Source: Google Trends.
Variables used: Monthly and weekly search index for the keyword `"America Invents Act"`.

3. Directory Structure
Folder / File Path	Description
├── README.md	This documentation file
├── data/	Cleaned and merged analysis datasets
│   ├──survival_anlys_data.dta	Application data for filing counts and application status
│   ├──patex_app_claims_20260720.dta	Application data for claim counts
│   ├──patview_patlevel.dta	Granted patent data for forward citations
│   ├──aia_shifting_monthidx.dta	Google search index data for control variables
│   └──aia_monthidx.dta	Google search index data for descriptive figures
├── code/	
│   ├── 01_figures.do	Generates Figures 1-3 & A.1.
│   ├── 02_main_regressions.do	Generates Tables 1-5
│   └── 03_robustness.do	Generates Tables 6-8 & A.1.-A.8.
└── output/	
       ├──  table/	Output directory for generated tables
       └── figure/	Output directory for generated figures

4. Instructions for Replication
(1)	Download the Repository: Download and extract all files into a local directory.
(2)	Set the Working Directory: Open 00_master.do and update the global path variable global root to match your local folder path.
(3)	Install Dependencies: Ensure all required packages listed in Section 1 are installed.
(4)	Run the Scripts: Run 00_master.do or run scripts 01 through 03 in sequential order. All tables and figures will be automatically exported to the output/ folder.

5. Mapping of Code to Tables and Figures
Paper Element	        Script File	            Output File
Figures 1-3 & A.1.	  01_figures.do	          output/figure/
Tables 1-5	          02_main_regressions.do	output/table/
Table 6-8 & A.1.-A.8. 03_robustness.do	      output/table/

6. Contact
For any questions regarding the data or code, please contact Yi-Ting Hsieh at yhsieh43@wisc.edu
