# Introduction 

**Title:** Berkeley PD Data Analysis 

**Authors:** Colin Johnston, Sun Yong Lee, Chloe O'Meany-Lucas, ______

**Background:** 

This project analyzes key questions in Berkeley PD's publicly available data sets through statistical and quantitative analysis in R. Key methods that are used to answer such questions include data visualization plots, statistical tests for independence, regression analysis, and others. Multiple functions have also been created for ease of data analysis or production of key visualizations. 

All of the work inside of these notebooks is able to be reproduced through the packages and dependencies in the environment.yml file in the main repository. 

**Questions:** 
(1) How do stop outcomes compare for individuals who are from Berkeley against those who are not?
(2) How can we use certain variables in Berkeley PD's stop data to estimate how long a stop will take? 
(3) How do traffic violations observed during police stops compare with the primary contributing factors of traffic collisions in the 2025 data?
(4) How do the amount of collision injuries compare by month between the years 2023 and 2026?
(5) What are the observable differences between the type of injury and type of object involved in collisions from 2023 to 2026?
(6)_____
(7)_____

-----------------------------
# Data Sources 

**Overview:** All data sources are found on [Berkeley PD's Open Data portal] (https://bpd-transparency-initiative-berkeleypd.hub.arcgis.com/search). For this project, three key data files are utilized to conduct analysis. 

(1) Berkeley PD Stop Data (2024 - Current)
-> Description: Contains information about stops by Berkeley Police officers including the nature of stops, the outcome of stops, and characteristics about the individuals stopped. The time frame of this data set includes the beginning of 2024 up until the current day. This data set is used to help answer questions 1, 2, and 3 . 

(2) Berkeley PD Collision Data (2011 - Current)
-> Description: Contains information about traffic collisions, including the year of the collision and primary contributing factors. This data set is used to answer question 3 by comparing the primary contributing factors of traffic collisions with traffic violations observed during police stops in 2025. Additionally, this data set contains information on types of collision injuries, when they occurred, and objects involved. This information is used to answer questions 4 and 5.

(3) _____

-----------------------------
# Package Structure 
**Visual Diagram** 

```
final-project-2-team-31/
└── scripts/
	├── 01_Stop_Data_Analysis_Real.ipynb
	├── traffic_violation_analysis.ipynb
	├── traffic_violation_functions.r
	├── 02_Collision_Data_injury.ipynb
	├── monthly_injury_by_year.R
	├── _____________
└── outputs/
	├── 01_Berkeley_Violations.png
	├── 02_NonBerkeley_Violations.png
	├── 03_Berkeley_Stop_Outcome.png
	├── 04_NonBerkeley_Stop_Outcome.png
	├── 05_Traffic_Violation_Comparison.png
	├── 06_Collision_Injury_Across_Time.png
	├── 07_Collision_Injury_and_Objects.png
	├── _____________
	├── _____________
	├── _____________
└── data/
	├── 01_Stop_Data.csv
	├── 02_Collision_Data.csv
	├── 03_Use_of_Force.csv
└── _build/
├── README.md
├── myst.yml
├── Makefile
├── instructions.md
```