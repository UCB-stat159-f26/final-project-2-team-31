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

All of the datasets are individually explored within each analysis notebook in `scripts`. From there, each analysis denotes individual adjustment, filtering, and variable mutation steps necessary to conduct analysis on specific questions. There are a couple of key assumptions made about the datasets that are valuable. For the Berkeley PD Stop Data, analysis about the residence type of individuals stopped assumes that there is a balanced enough split of individuals who are from the city of Berkeley and individuals not from the city of Berkeley. This assumption holds true after further explorations of the data. Similarly, this analysis assumes that there is a significant number of collisions and injuries in a given month of a year. To ensure that substantial analysis can occur with stop offenses and collision offenses, this analysis assumes that these violations are recorded in the same manner and in the same fashion for both routine stops and emergency collisions. **[INSERT USE OF FORCE ASSUMPTIONS]**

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



## Collision Outcomes 

### Seasonality and Type of Collision Exploration 
![](outputs/06_Collision_Injury_Across_Time.png)
For 2023-2025, months later in the year (November, October, and September respectively) had the highest number of collision injuries in Berkeley, California. This trend could likely continue given future data for November and December in 2026.

![](outputs/07_Collision_Injury_and_Objects.png)
There appears to be a lesser percentage of possible injuries between vehicles and non-moving objects than with bikes or pedestrians. This could be due to a lesser severity of injuries occurring for this category, which is supported by the reduced percentage of minor and serious injuries compared to the other two categories. Interestingly, vehicle collisions with bikes and those with pedestrians have very similar proportions of injury types, as shown above, which may be due to the inclusion criteria for the incident category. 

### Stop and Collision Offenses Exploration 




# Conclusion 

There are some noticeable takeaways from the explorations conducted for these two key themes of exploration. Firstly, the data explorations with the Stop Data demonstrate a statistically significant difference in the type of stops for those from Berkeley and those not from Berkeley, which aligns with extensive criminology research regarding the geographical nature of where crimes occur relative to a perpetrator's "activity node". The Collision Data showed a high number of injuries later in the year for the fall months from 2023 to 2026, and it would be interesting to explore the contributing factors for this in the future. One suggestion would be exploring the types of collisions that occur (relative to the involved objects) during those months every year. Furthering the relationship between type of injuries and type of collision objects, collisions between 4-wheel vehicles and **motorcycles, bicycles, and electric bikes** and collisions between 4-wheel vehicles and **pedestrians** showed similar proportions injury types. This similarity is interesting, and could be explored from an alternative angle of _amount of injury_ instead of _amount that resulted in injury_.

