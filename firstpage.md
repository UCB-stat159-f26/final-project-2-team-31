# Overview 

**Title:** Berkeley PD Data Analysis 

**Authors:** Colin Johnston, Sun Yong Lee, Chloe O'Meany-Lucas, Kavin Jegathesan

**Binder**
[![Binder](https://mybinder.org/badge_logo.svg)](https://mybinder.org/v2/gh/UCB-stat159-f26/final-project-2-team-31/HEAD)

This project analyzes key questions in Berkeley PD's publicly available data sets through statistical and quantitative analysis in R. Key methods that are used to answer such questions include data visualization plots, statistical tests for independence, regression analysis, and others. Multiple functions have also been created for ease of data analysis or production of key visualizations. Key questions related to stops made, collisions responded to, and use of force by Berkeley PD are proposed and answered in separate analysis notebooks. This is meant to explore the relationships between key variables in these datasets and their real-world implications for policing and public safety in Berkeley. 

# Data Sets 

**Overview:** All data sources are found on [Berkeley PD's Open Data portal] (https://bpd-transparency-initiative-berkeleypd.hub.arcgis.com/search). For this project, three key data files are utilized to conduct analysis. 

(1) Berkeley PD Stop Data (2024 - Current)

-> Description: Contains information about stops by Berkeley Police officers including the nature of stops, the outcome of stops, and characteristics about the individuals stopped. The time frame of this data set includes the beginning of 2024 up until the current day. 

(2) Berkeley PD Collision Data (2011 - Current)

-> Description: Contains information about traffic collisions, including the year of the collision and primary contributing factors. 

(3) Berkeley PD Use of Force Data (2021 - Current)

-> Description: Contains information about the characteristics of incidents where use of force was used on individuals in Berkeley, including the reason for such action and the type of force used. 

# Project Website 

This is the project website! It can be found at this link: https://ucb-stat159-f26.github.io/final-project-2-team-31/ 

# Repository Structure 

- `_build` -> a directory that stores all necessary files to construct the MyST website
- `data` -> a directory with all three data CSV files used for analysis
- `main` -> a directory with the main narrative file
- `outputs` -> a directory with all outputs produced from 'scripts' displayed in the main narrative
- `scripts` -> a directory with all analysis scripts
- `aidocumentation.txt` -> a file containing all team members' AI prompts and outputs
- `environment.yml` -> a file containing all necessary dependencies and packages used to create the 'team31' environment
- `finalmainnarrative.md` -> a file containing the main narrative of the project and an overview of key results 
- `firstpage.md` -> a file that contains all information used on the about page of the MyST website
- `contributionreflection.md` -> a file that contains all contribution statements and reflections from project members
- `LICENSE` -> a file that contains all information related to the 3-Clause BSD License
- `Makefile` -> a file that stores all necessary Makefile commands including 'env' and 'all'
- `myst.yml` -> a file that creates the template of the MyST website
- `README.md` -> a file that outlines the overall structure of the project and usage, similar to this page

# Setup 

(1) **Clone the repository**

-> Use the following command in Bash to clone the repository:

git clone https://github.com/UCB-stat159-f26/final-project-2-team-31.git

(2) **Create and Activate the Environment**

-> Use the following commands in Bash to create and activate the environment with the required packages:

make env
source activate team 31

(3) **Employ the R Kernel**

-> Use the following commands in Bash to ensure that the proper kernel is running in the respective ipynb notebooks: 

Rscript -e 'IRkernel::installspec(name = "team31", displayname = "R - Team 31")'

**Note: If this kernel does not work or is overloaded for whatever reason, please select the base r kernel. Necessary packages are loaded into the ipynb files**

# Other Make Commands 

The analysis for this project is contained inside of scripts under the relevant .ipynb notebooks. A user can either choose to run all of the cells in each of these notebooks manually, or run:

make all 

This will produce all of the outputs from the notebooks.

make test

This command runs all of the tests for the functions inside of `scripts`. If all tests pass, the command should run all the way through and produce "All tests passed" for each test. 

# License
This project contains a 3-Clause BSD license outlined in the LICENSE file.
