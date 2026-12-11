# Introduction 

**Title:** Berkeley PD Data Analysis 

**Authors:** Colin Johnston, Sun Yong Lee, Chloe O'Meany-Lucas, Kavin Jegathesan

**Background:** 

This project analyzes key questions in Berkeley PD's publicly available data sets through statistical and quantitative analysis in R. Key methods that are used to answer such questions include data visualization plots, statistical tests for independence, regression analysis, and others. Multiple functions have also been created for ease of data analysis or production of key visualizations. 

All of the work inside of these notebooks is able to be reproduced through the packages and dependencies in the environment.yml file in the main repository. 

**Motivation:**

The motivation for this is to dissect key components of Berkeley PD's open data sets. Primarily, our questions attempt to explore the nature of the outcomes of stops, collisions, and use of force based on other variables. Through using this analysis, our team hopes that users can better understand the demographics of individuals involved in Berkeley PD response events and the outcomes of said events. Ultimately, this data analysis increases transparency surrounding the engagement that Berkeley PD has with the Berkeley community. 

**Questions:** 
1. How do stop outcomes compare for individuals who are from Berkeley against those who are not?
2. How can we use certain variables in Berkeley PD's stop data to estimate how long a stop will take? 
3. How do traffic violations observed during police stops compare with the primary contributing factors of traffic collisions in the 2025 data?
4. How do the amount of collision injuries compare by month between the years 2023 and 2026?
5. What are the observable proportional differences between the type of injury and type of object involved in collisions from 2023 to 2026?
6. Is there a correlation between the race of a subject and level of force used against them? 
7. Is there a relationship between the age of a subject and the level of force used against them?

**Binder**
[![Binder](https://mybinder.org/badge_logo.svg)](https://mybinder.org/v2/gh/UCB-stat159-f26/final-project-2-team-31/HEAD)

**Website**
https://ucb-stat159-f26.github.io/final-project-2-team-31/ 

-----------------------------
# Data Sources 

**Overview:** All data sources are found on [Berkeley PD's Open Data portal] (https://bpd-transparency-initiative-berkeleypd.hub.arcgis.com/search). For this project, three key data files are utilized to conduct analysis. 

1. Berkeley PD Stop Data (2024 - Current)

-> Description: Contains information about stops by Berkeley Police officers including the nature of stops, the outcome of stops, and characteristics about the individuals stopped. The time frame of this data set includes the beginning of 2024 up until the current day. This data set is used to help answer questions 1, 2, and 3. 

2. Berkeley PD Collision Data (2011 - Current)

-> Description: Contains information about traffic collisions, including the year of the collision and primary contributing factors. This data set is used to answer question 3 by comparing the primary contributing factors of traffic collisions with traffic violations observed during police stops in 2025. Additionally, this data set contains information on types of collision injuries, when they occurred, and objects involved. This information is used to answer questions 4 and 5.

3. Berkeley PD Use of Force Data (2021 - Current) 

-> Description: Contains information about the characteristics of incidents where use of force was used on individuals in Berkeley, including the reason for such action and the type of force used. This data set is used to answer questions 6 and 7. 

-----------------------------
# Setup

1. **Clone the repository**

-> Use the following command in Bash to clone the repository:

```{bash}
git clone https://github.com/UCB-stat159-f26/final-project-2-team-31.git
```

2. **Create and Activate the Environment**

-> Use the following commands in Bash to create and activate the environment with the required packages:

```{bash}
make env
source activate team31final
```

3. **Employ the R Kernel**

-> Use the following commands in Bash to ensure that the proper kernel is running in the respective ipynb notebooks: 

```{bash}
Rscript -e 'IRkernel::installspec(name = "team31final", displayname = "R - Team 31")'
```
-----------------------------
# Conducting Analysis 

The analysis for this project is contained inside of scripts under the relevant .ipynb notebooks. A user can either choose to run all of the cells in each of these notebooks manually, or run:

```{bash}
make all 
```

This make command produces all of the relevant outputs inside of the 'output' folder.

## Function Testing

To verify that the traffic violation functions work as expected, run the following command from the root directory of the repository:

```bash
Rscript scripts/test_traffic_violation_functions.r
```

The tests verify vehicle code extraction, traffic violation classification, and primary collision factor classification. If all tests pass, the script prints "All tests passed".

-----------------------------
# License

This project uses a 3-Clause BSD License. As reflected in other open and reproducible data science projects found on GitHub or other open repository sites, our team hopes to promote transparent and usable code for those viewing the project. As per the specifications in the 'LICENSE' file, we do ask that anyone reusing and publishing our code do give credit through using our listed names. 

-----------------------------
# Package Structure 
**Visual Diagram** 

```
final-project-2-team-31/
└── build/
└── data/
	├── 01_Stop_Data.csv
	├── 02_Collision_Data.csv
	├── 03_Use_of_Force.csv
└── outputs/
	├── 01_Berkeley_Violations.png
	├── 02_NonBerkeley_Violations.png
	├── 03_Berkeley_Stop_Outcome.png
	├── 04_NonBerkeley_Stop_Outcome.png
	├── 05_Traffic_Violation_Comparison.png
	├── 06_Collision_Injury_Across_Time.png
	├── 07_Collision_Injury_and_Objects.png
	├── 08_Force_Age.png
	├── 09_Force_Race.png
└── scripts/
    ├── 12_test_monthly_injury_by_year.R
	├── 11_test_traffic_violation_functions.r
	├── 10_traffic_violation_functions.r
	├── 09_test_stop_residency_summary.r
	├── 08_stop_residency_summary.r
	├── 07_monthly_injury_by_year.r
	├── 06_test_force_helpers.r
	├── 05_force_helpers.r
	├── 04_Traffic_Collision_violation_Analysis.ipynb
	├── 03_Force_Analysis.ipynb
	├── 02_Collision_Data_Injury_Analysis.ipynb
    ├── 01_Stop_Data_Analysis.ipynb
├── .gitignore
├── LICENSE
├── Makefile
├── README.md
├── aidocumentation.txt
├── environment.yml 
├── finalmainnarrative.md
├── firstpage.md
├── contributionreflection.md
├── myst.yml
```

**Inputs**
1. All three csv files in the `data` folder are used for the `scripts` folder
2. All .r files in `scripts` are all function inputs to respective analyses components in the `scripts` folder 
3. The `Makefile` and `environment.yml` are used to set up the analysis in `scripts` notebooks 
4. Output images in `outputs` are used for the `finalmainnarrative.md`

**Outputs**
1. All output images from results in the `scripts` notebooks are found in `outputs`
2. The analysis in `finalmainnarrative.md` is the output of all notebooks and images in `scripts` and `outputs` 
