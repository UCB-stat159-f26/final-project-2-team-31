# Introduction 

**Contributors: Colin Johnston, Sun Yong Lee, Chloe O'Meany-Lucas, Kavin Jegathesan**

Public safety is a key priority for many who live in highly populated urban areas. Some of the most instrumental entities in ensuring general public safety and citizen wellness in a given area include police departments. The Berkeley Police Department has long been a champion of promoting transparent law enforcement, emergency response, and other public safety interventions through their [Berkeley Police Transparency Hub](https://bpd-transparency-initiative-berkeleypd.hub.arcgis.com/). Through this initiative, the Berkeley Police Department has posted comprehensive annual crime reports since 2014 and has published up-to-date CSV files displaying characteristics of all types of policing activities in the city of Berkeley and just outside of it. Promoting this type of transparency is critical for the general public. Nonetheless, policing activity, arrests, use of force, collision investigations, and other intervention measures can often demonstrate statistically significant or prominent patterns that can yield valuable insights to the general public 

This project analyzes three key public data sets released by the Berkeley Police Department to assess the characteristics and trends of public safety matters 

# Analysis Themes 

To ensure a wide but focused breadth of analysis across three data sets, this project attempts to dig further into trends surrounding two key themes:

1. **The characteristics of individuals facing police action by Berkeley PD**
2. **The outcomes of collisions responded to by Berkeley PD**

In regard to the characteristics of individuals facing police action, this project assesses how the nature and type of stops and offenses vary in terms of geographic residence of the individual who is stopped. Further, for more involved incidents, particularly with arrests or detentions, another exploration assesses characteristics of those who have some level of force used against them.

In regard to the outcomes of collisions, one exploration assesses the overall characteristics of such incidents; this includes when and how accidents occur and the objects involved in such matters. Another exploration assesses the relationship between the vehicle and traffic-related violations that individuals are stopped for and those that most frequently cause collisions. 

Comprehensively, these two themes explore some of the most critical public safety issues in Berkeley.

# Data Overview & Assumptions

The data that was used in these analysis components was extracted from the [Berkeley Police Department's Public Data Portal](https://bpd-transparency-initiative-berkeleypd.hub.arcgis.com/search), which is the data portal component of the Berkeley Police Transparency Hub. These files are all downloadable CSV files, which are stored in the `data` folder at the top level of the project repository. The data files used include:

- Berkeley PD Stop Data (2024 - Current)
- Berkeley PD Collision Data (2011 - Current)
- Berkeley PD Use of Force Data (2021 - Current)

All of the datasets are individually explored within each analysis notebook in `scripts`. From there, each analysis denotes individual adjustment, filtering, and variable mutation steps necessary to conduct analysis on specific questions. There are a couple of key assumptions made about the datasets that are valuable. For the Berkeley PD Stop Data, analysis about the residence type of individuals stopped assumes that there is a balanced enough split of individuals who are from the city of Berkeley and individuals not from the city of Berkeley. This assumption holds true after further explorations of the data. Similarly, this analysis assumes that there is a significant number of collisions and injuries in a given month of a year. Although traffic violations and primary collision factors are recorded differently in the two datasets, this analysis assumes that they can be meaningfully compared by classifying them into five common categories. Vehicle codes and collision records that could not be classified into these categories were excluded from the percentage calculations.

Use of force incidents could lead to many rows in case there were more than one officers or more than one actions. For the purpose of our analysis, we divided all these rows into pairs of incidents and subjects. We then used the maximum number of force level (1 to 4) associated with each of these subjects in the particular incident. Out of the total 9,936 rows, 49 did not have any information about the particular subject. Out of these, 2,454 incident-subject pairs existed. For the analysis of comparison, both the numbered force level and the recorded information on the characteristic were necessary.

# Findings 

The following discussion incorporates output images from key plots and charts produced from analysis on the above themes and sub-explorations. 

## Police Action - Individual's Characteristics 

### Berkeley v.s non-Berkeley Residence Exploration 

The first exploration involved assessing how the stop violations and outcomes of those who are from Berkeley differed from those who are not from Berkeley. To assess this, plots were created for violation types based on two separate data sets - one for individuals from Berkeley and one for individuals not from Berkeley. Those plots are seen below.

![Berkeley Violations](outputs/01_Berkeley_Violations.png)

![Non-Berkeley Violations](outputs/02_NonBerkeley_Violations.png)

As can be seen from the plots above, the most common violations for non-Berkeley residents are vehicle-related, whereas there are three major violations for Berkeley residents that are not vehicle-related. These non-vehicle-related offenses also turn out to be more significant crimes. This is likely attributed to a concept in criminology where individuals are more likely to commit crimes near "activity nodes" such as their home and school as opposed to farther away ([Curtis-Ham et. al, 2022](https://link.springer.com/article/10.1007/s11896-022-09540-8)). 

The second component of this analysis explored stop outcomes for those who are from Berkeley and those not from Berkeley as done previously. Plots for those distributions of outcomes are seen below. 

![Berkeley Outcomes](outputs/03_Berkeley_Stop_Outcome.png)

![Non-Berkeley Outcomes](outputs/04_NonBerkeley_Stop_Outcome.png)

Clearly, those stopped from Berkeley are seemingly arrested at a higher proportion as compared to those who are stopped and not from Berkeley. This again likely relates to the previous analysis which shows that most offenses for those not from Berkeley are less severe traffic infractions, which typically do not warrant arrests. 

### Use of Force Exploration 

The stop analysis compared outcomes by residence. Here we ask how the highest recorded force level varied by age and race among people involved in reported use-of-force incidents. Each bar shows the percentage of subject-incident pairs within that group at each peak level.

![Distribution of peak recorded force levels within each age group](outputs/08_Force_Age.png)

The 18–24 age group stands out. Level 2 was the most common peak for this group (134 of 223 cases, or 60.1%), while Level 1 was the most common peak in every other age group. Across individual ages, there was little tendency for peak force to rise or fall with age (Spearman’s ρ = −0.046). Restricting the comparison to single-subject incidents brought the correlation even closer to zero (ρ = −0.014).

![Distribution of peak recorded force levels within each recorded race category](outputs/09_Force_Race.png)

The two largest recorded race groups differed most at Level 2, which accounted for 40.6% of Black subject-incident pairs and 31.2% of White subject-incident pairs. At Level 3 the order reversed (10.0% and 14.7%, respectively). Across all race categories and levels, the association was weak (Cramér’s V = 0.088) and was similar in single-subject incidents. Group size matters when reading the figure. For example, the 40% at Level 3 in the Native American category represents two of just five cases.

## Collision Outcomes 

### Seasonality and Type of Collision Exploration

![](outputs/06_Collision_Injury_Across_Time.png)

For 2023-2025, months later in the year (November, October, and September, respectively) had the highest number of collision injuries in Berkeley, California. This trend could likely continue given future data for November and December in 2026.

![](outputs/07_Collision_Injury_and_Objects.png)

There appears to be a lesser percentage of possible injuries between vehicles and non-moving objects than with bikes or pedestrians. This could be due to a lesser severity of injuries occurring for this category, which is supported by the reduced percentage of minor and serious injuries compared to the other two categories. Interestingly, vehicle collisions with bikes and those with pedestrians have very similar proportions of injury types, as shown above, which may be due to the inclusion criteria for the incident category. 

### Stop and Collision Offenses Exploration 
This exploration assessed whether the types of traffic violations commonly cited during police stops are similar to the primary contributing factors of traffic collisions. Both the Stop Data and Collision Data were filtered to include only records from 2025, and the Stop Data was further restricted to vehicular stops. To allow for a consistent comparison, vehicle codes and collision factors were classified into five common categories: Speed, Traffic Sign / Signal, Failure to Yield, Turning / Lane / Movement, and DUI / Impaired Driving.

Since the two datasets contain different numbers of observations, the frequencies were converted into percentages. The resulting distributions are shown in the plot below.

![Traffic Violation Comparison](outputs/05_Traffic_Violation_Comparison.png)

As can be seen from the plot above, traffic sign and signal violations account for approximately 62.8% of classified vehicle codes in the Stop Data but only 9.9% of classified collision records. This represents the largest difference between the two distributions. In contrast, speed-related violations account for only 2.7% of classified vehicle codes in the Stop Data but 21.5% of classified collision records. Similar differences can be observed for failure to yield and DUI-related violations.

Turning, lane, and movement-related violations show the smallest difference between the two datasets, accounting for 25.6% of classified vehicle codes in the Stop Data and 29.7% of classified collision records.

These findings demonstrate that the types of traffic violations most frequently cited during police stops do not necessarily correspond to the most common primary contributing factors of traffic collisions.

Nonetheless, these results should be interpreted with caution. Approximately 56.2% of extracted vehicle codes and 7.7% of collision records could not be classified into the five selected categories and were therefore excluded from the percentage calculations. Furthermore, the two datasets do not contain a common identifier that allows individual stops to be linked to individual collisions. Therefore, this analysis identifies differences between the overall distributions rather than establishing a causal relationship between traffic enforcement and collision frequency.


# Conclusion 

There are some noticeable takeaways from the explorations conducted for these two key themes of exploration. Firstly, the data explorations with the Stop Data demonstrate a statistically significant difference in the type of stops for those from Berkeley and those not from Berkeley, which aligns with extensive criminology research regarding the geographical nature of where crimes occur relative to a perpetrator's "activity node". The Collision Data showed a high number of injuries later in the year for the fall months from 2023 to 2026, and it would be interesting to explore the contributing factors for this in the future. One suggestion would be exploring the types of collisions that occur (relative to the involved objects) during those months every year. Furthering the relationship between type of injuries and type of collision objects, collisions between 4-wheel vehicles and **motorcycles, bicycles, and electric bikes** and collisions between 4-wheel vehicles and **pedestrians** showed similar proportions of injury types. This similarity is interesting and could be explored from an alternative angle of _amount of injury_ instead of _amount that resulted in injury_.

For the report’s question about who experiences police action, the use-of-force records show that peak level had little overall association with recorded age or race, even though Level 2 was especially common among 18–24-year-olds. These findings describe encounters in which force was recorded. Estimating how often people in each group experienced force during a police contact would also require counts of contacts in which no force was recorded.

Furthermore, the comparison between traffic violations recorded during police stops and primary contributing factors of collisions reveals considerable differences between the two distributions. While traffic sign and signal violations dominate the classified Stop Data, speed, failure to yield, and impaired driving account for substantially larger proportions of classified collision records. These findings highlight differences between recorded traffic enforcement activity and traffic safety outcomes. However, further research would be necessary to determine whether changes in traffic enforcement could influence collision frequency.