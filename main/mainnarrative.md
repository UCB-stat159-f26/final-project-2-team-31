# Introduction - Stop Data Analysis 

## Research Questions 

**How do the stop outcomes of those who live in Berkeley differ from those of those who live in other places?**

**Does being a Berkeley resident influence the duration of a stop with Berkeley PD?**

## Data Overview

The data that is used in this analysis includes the Berkeley PD Stop Data (2024 - Current). As outlined in the README.md, the data here tracks numerous characteristics of stops made by Berkeley PD during the years of 2024, 2025, and part of 2026. In order to ensure that the data was sufficient for analysis, a couple of key steps were taken for data cleaning and variable manipulation. Firstly, important variables of interest, such as a stop Record ID. From there, several variables were used to make new indicator columns to conduct binary categorical variable analysis. Those include: 

(1) **FromBerkeley**: an indicator variable that denotes if a certain individual has a primary residence in Berkeley, California or not. 

-> Original Variable Used: CityOfResidence

-> Possible Values: "From Berkeley", "Not From Berkeley" 

(2) **VehicleOffense**: an indicator variable that denotes if a certain individual has committed a vehicle or non-vehicle offense in an arrest. 

-> Original Variable Used: OffenseType

-> Possible Values: "Vehicle Violation", "Not Vehicle Violation" 

(3) **IsArrest**: an indicator variable that denotes if a certain individual has committed a vehicle or non-vehicle offense in an arrest. 

-> Original Variable Used: ResultOfStop

-> Possible Values: "Arrest", "Not Arrest"

(4) **UseOfForce**: an indicator variable that denotes if a certain individual has committed a vehicle or non-vehicle offense in an arrest. 

-> Original Variable Used: ForceActionsTaken

-> Possible Values: "No", "Yes" 

## Data Assumptions

For the data, the most significant assumption that was made is that there are sufficient observations of both violations and unique stops for those who are recorded in the dataset. From a preliminary exploration of the final dataframes used for analysis, there are exactly 5363 stop outcomes/violations for those from Berkeley and 6862 for those not from Berkeley. The large and seemingly balanced share of observations between the two groups is compelling enough to show that there are enough observations to conduct significant analysis on with other variables. 

One of the variables in the data set, StopDuration, was used as an outcome variable in a logistic regression with FromBerkeley and several other variables. Because of the nature of stop times, an assumption was made that the data was roughly normal. However, further inspection revealed a series of significantly large outliers, including several stops spanning hours at a time. To account for this discrepancy in the first assumption, the outcome variable was logged to ensure that outlier values were condensed. 

# Motivation for Research Question 

There were a couple of motivations to pursue this research question. Primarily, I hope to assess if living in Berkeley contributed to fewer overall vehicle stops and/or violations by the Berkeley Police Department. Secondarily, I wanted to gauge if the types of violations differed for those who live in Berkeley and those who do not. With the primary assumption that those who do not live in Berkeley are simply traveling through the city to get to their homes or another place, I hypothesized that the types of violations for those who were not from Berkeley to be largely limited to vehicle violations as opposed to those of their Berkeley counterparts. Ultimately, I wanted to see if the location of residence for those stopped had any influence on the characteristics of a stop. 


# Core Methods/Computations/Graphic Types 

All primary graphics are created using ggplot. For statistical analysis, two key methods are used, including:

(1) Chi-square tests of independence 

(2) Logarithmic linear regression 


## Packages Used

The following packages are used for coding and analysis:

(1) tidyverse

(2) rlang

(3) stringr

(4) lubridate 

# Summary of Findings 

There are several interesting findings from the conducted analysis. 

(1) **Violation Differences**

A simple frequency plot of the top 10 most common violation types for those from Berkeley and those not from Berkeley reveals that Berkeley residents are more likely to receive non-vehicle-related violations and violations related to drug use or possession. 

This is likely attributed to the fact that Berkeley residents are much more likely to not be transporting themselves with a vehicle as opposed to those not from Berkeley. As for the violations related to drug use, this result may be a little bit more surprising. It would also seem logical for those traveling through Berkeley to be cited for drug use or possession charges if they or their vehicle is searched. However, the data implies that this stop result is less common for this subgroup of those stopped.

![Berkeley Violations](../outputs/01_Berkeley_Violations.png)

![Non-Berkeley Violations](../outputs/02_NonBerkeley_Violations.png)

(2) **Stop Outcomes**

From analysis conducted on stop outcomes, particularly focusing on arrests, the data shows that those from Berkeley are 13 percentage points more likely to get arrested at a stop by Berkeley PD. Further, almost **90%** of stops for non-Berkeley residents result in a citation or verbal warning while that percentage falls to just over **70%** for those from Berkeley. 

These differences are stark. The previous findings show that most violations committed by non-Berkeley residents are vehicle violations. Although most vehicle violations can result in an arrest, it seems that those who are stopped by Berkeley PD who are non-Berkeley residents are not receiving these types of violations. This is seemingly true of the most common type of violations for non-Berkeley residents in the previous analysis component. Nonetheless, those from Berkeley are more likely to be arrested during a stop, which coincides with a higher rate of violations for drug-related use or possession as shown in the first analysis component. 

![Berkeley Outcomes](../outputs/03_Berkeley_Stop_Outcome.png)

![Non-Berkeley Outcomes](../outputs/04_NonBerkeley_Stop_Outcome.png)

(3) **Stop Duration** 

As per a second pre-registration question, I sought to explore the relationship between key characteristics and outcomes of stops and the overall time that a stop took. To control for as many factors as possible, I included the variables of VehicleOffense, IsArrest, and UseOfForce alongside FromBerkeley to determine the effect that being from Berkeley had on the StopDuration for an arrest. For those who have a residence in Berkeley, stops are statistically significant **4.56% longer** than those of their non-Berkeley counterparts after controlling for the three other aforementioned variables.

This finding is also compelling. It assumes that those from Berkeley are likely to face a longer stop duration than those who are not from Berkeley. Nonetheless, I am still skeptical of the true validity of this result. It is likely that there are other outcome variables that help to determine the stop duration that would reduce the overall significance of the FromBerkeley variable in the regression. 

----------------- 

# Introduction - Traffic Violation and Collision Analysis

## Research Question

How do traffic violations observed during police stops compare with the primary contributing factors of traffic collisions in the 2025 data?

## Data Overview

This analysis uses two datasets: the Berkeley PD Stop Data and Collision Data. Both datasets were filtered to include only records from 2025. The Stop Data was further filtered to include only vehicular stops.

Since the two datasets use different formats to describe traffic violations and collision factors, vehicle codes were extracted and classified into five common categories:

(1) Speed

(2) Traffic Sign / Signal

(3) Failure to Yield

(4) Turning / Lane / Movement

(5) DUI / Impaired Driving

These categories allow for a consistent comparison between traffic violations recorded during police stops and the primary contributing factors of traffic collisions.

## Data Assumptions

The main assumption is that traffic violations and primary collision factors can be meaningfully compared using the same five categories.

Records and vehicle codes that could not be assigned to these categories were excluded when calculating percentages. A total of 774 classified vehicle codes from the Stop Data and 724 classified collision records from the Collision Data were included in the final comparison.

One important limitation is that the two datasets do not contain a common identifier that allows individual stops to be linked to individual collisions. Therefore, this analysis compares the overall distributions rather than establishing a causal relationship between traffic violations and collisions.



# Motivation for Research Question 

The primary motivation for this research question was to investigate whether the types of traffic violations commonly cited during police stops are similar to the factors commonly associated with traffic collisions.

I wanted to understand whether violations that receive frequent police enforcement also represent a large proportion of the primary contributing factors of collisions. Comparing these distributions may help identify differences between recorded traffic enforcement activity and traffic safety outcomes.

# Core Methods/Computations/Graphic Types 

Three custom R functions were developed to extract vehicle codes, classify traffic violations, and classify primary collision factors.

The frequency of each category was calculated separately for the two datasets. Since the datasets contain different numbers of observations, the frequencies were converted into percentages to allow for a more meaningful comparison.

A grouped bar chart was created to visualize the percentage distributions across the five categories.

## Packages Used

The following package was used for visualization:

(1) ggplot2

Base R functions were used for data cleaning, filtering, classification, and percentage calculations.



# Summary of Findings 

The analysis reveals several notable differences between traffic violations recorded during police stops and the primary contributing factors of traffic collisions.

![Traffic Violation Comparison](../outputs/05_Traffic_Violation_Comparison.png)

(1) **Traffic Sign / Signal**

Traffic sign and signal violations account for approximately 62.8% of classified vehicle codes in the Stop Data but only 9.9% of classified collision records. This represents the largest difference between the two datasets.

(2) Speed

Speed-related violations account for approximately 2.7% of classified vehicle codes in the Stop Data, compared with 21.5% of classified collision records.

(3) Failure to Yield

Failure to yield accounts for approximately 8.7% of classified vehicle codes in the Stop Data and 25.6% of classified collision records.

(4) Turning / Lane / Movement

Turning, lane, and movement-related violations account for approximately 25.6% of classified vehicle codes in the Stop Data and 29.7% of classified collision records. This category shows the smallest difference between the two datasets.

(5) DUI / Impaired Driving

DUI and impaired driving account for approximately 0.3% of classified vehicle codes in the Stop Data but 13.3% of classified collision records.

Overall, the distributions of traffic violations recorded during police stops differ considerably from the distributions of primary collision factors. Traffic sign and signal violations dominate the Stop Data, while turning and movement-related violations, failure to yield, and speed account for larger proportions of collision factors.

However, these findings should be interpreted with caution because approximately 56.2% of extracted vehicle codes and 7.7% of collision records could not be classified into the five selected categories. The results describe differences between the classified observations and do not establish whether police enforcement directly affects collision frequency.

----------------- 

# Introduction - [My Section]
## Data Overview
## Data Assumptions


# Motivation for Research Question 


# Core Methods/Computations/Graphic Types 
## Packages Used


# Summary of Findings 

----------------- 

# Introduction - [My Section]
## Data Overview
## Data Assumptions


# Motivation for Research Question 


# Core Methods/Computations/Graphic Types 
## Packages Used


# Summary of Findings 