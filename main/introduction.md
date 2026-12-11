# Contribution Statement 

- **Colin Johnston**: Created a template for the README.md, produced the environment.yml file, and created the 01_Stop_Data_Analysis_Real.ipynb script in scripts.
- **Kavin** analyzed how peak recorded force level varied with subject race and age. This portion includes two R notebooks, the functions and tests used to group records by subject and incident, and the figures and build commands for reproducing the results.
- _________:
- _________:

# Personal Reflections

- **Colin Johnston**:
    - **Things Learned:** In this project, I learned that the real-world distribution of continuous variables can often be not as predicted. I largely believe that I overestimated the impact that random variations in data and outliers can have in skewing the normality of certain variables. This project brought this to light. This project also taught me the value in exploring the plausible conclusion that many variables in a data set can jointly contribute to one outcome variable. As such, I learned that a regression or prediction model of any sort can be better implemented with several variables.
    - **Difficult Points:** I think that the most difficult part of the analysis for the stop data was ensuring that the discrepancy between the number of violations per person and the outcome of an arrest for a single person was adequately distinguished. For example, the stop data set will display the one or more violations that an individual has committed. However, it will also list in each of those observations the outcome of the stop: either an arrest, citation, warning, or some other type of outcome. The counts of these are misleading as someone can be listed as arrested multiple times, but they actually were arrested once for multiple violations. I think that this problem was made clear in core components of the analysis.
    - **Doing things Differently:** In a future project, I would have sought to have more collaborative and interwoven questions with teammates. I believe that this would make for a very unique and compelling combined analysis. I would have also spent more time structuring the main analysis notebook in a more connected way. 