# Introduction 

**Title:** Berkeley PD Data Analysis 

**Authors:** Colin Johnston, _____, _______, ______

**Background:** 

This project analyzes key questions in Berkeley PD's publicly available data sets through statistical and quantitative analysis in R. Key methods that are used to answer such questions include data visualization plots, statistical tests for independence, regression analysis, and others. Multiple functions have also been created for ease of data analysis or production of key visualizations. 

All of the work inside of these notebooks is able to be reproduced through the packages and dependencies in the environment.yml file in the main repository. 

**Questions:** 
(1) How do stop outcomes compare for individuals who are from Berkeley against those who are not?
(2) How can we use certain variables in Berkeley PD's stop data to estimate how long a stop will take? 
(3)_____
(4)_____
(5)_____
(6)_____

-----------------------------
# Setup

Link to Website: https://ucb-stat159-f26.github.io/final-project-2-team-31/ 


(1) **Cone this Repository**

-> run 'git clone https://github.com/UCB-stat159-f26/final-project-2-team-31.git' in bash

(2) **Build the Environment**

-> Using 'make env' in bash OR 'conda env create -f environment.yml'

-> Activate the environment using 

-----------------------------
# Data Sources 

**Overview:** All data sources are found on [Berkeley PD's Open Data portal] (https://bpd-transparency-initiative-berkeleypd.hub.arcgis.com/search). For this project, three key data files are utilized to conduct analysis. 

(1) Berkeley PD Stop Data (2024 - Current)

-> Description: Contains information about stops by Berkeley Police officers including the nature of stops, the outcome of stops, and characteristics about the individuals stopped. The time frame of this data set includes the beginning of 2024 up until the current day. This data set is used to help answer questions 1, 2, and _____ . 

(2) _____

(3) _____

-----------------------------
# Package Structure 
**Visual Diagram** 

```
final-project-2-team-31/
└── _build/
└── data/
	├── 01_Stop_Data.csv
	├── 02_Collision_Data.csv
	├── 03_Use_of_Force.csv
└── data/
	├── mainnarrative.md
└── outputs/
	├── 01_Berkeley_Violations.png
	├── 02_NonBerkeley_Violations.png
	├── 03_Berkeley_Stop_Outcome.png
	├── 04_NonBerkeley_Stop_Outcome.png
	├── _____________
	├── _____________
	├── _____________
	├── _____________
	├── _____________
	├── _____________
└── scripts/
	├── 01_Stop_Data_Analysis_Real.ipynb
	├── _____________
	├── _____________
	├── _____________
├── environment.yml
├── instructions.md
├── Makefile
├── myst.yml
├── README.md
```