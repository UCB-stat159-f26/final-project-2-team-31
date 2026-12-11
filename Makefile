STOPOUTPUTS = outputs/01_Berkeley_Violations.png \
          outputs/02_NonBerkeley_Violations.png \
          outputs/03_Berkeley_Stop_Outcome.png \
          outputs/04_NonBerkeley_Stop_Outcome.png

TRAFFICOUTPUTS = outputs/05_Traffic_Violation_Comparison.png

COLLISIONINJURYOUTPUTS = outputs/06_Collision_Injury_Across_Time.png \
                        outputs/07_Collision_Injury_and_Objects.png

FORCEOUTPUTS = outputs/08_Force_Age.png outputs/09_Force_Race.png

.PHONY : all clean env force test

all : $(STOPOUTPUTS) $(TRAFFICOUTPUTS) $(COLLISIONINJURYOUTPUTS) force

$(STOPOUTPUTS) &: scripts/01_Stop_Data_Analysis_Real.ipynb data/01_Stop_Data.csv
	jupyter nbconvert --to notebook --execute --output-dir=/tmp scripts/01_Stop_Data_Analysis_Real.ipynb

$(TRAFFICOUTPUTS) : scripts/traffic_violation_analysis.ipynb \
                    scripts/traffic_violation_functions.r \
                    data/01_Stop_Data.csv \
                    data/02_Collision_Data.csv
	jupyter nbconvert --to notebook --execute --output-dir=/tmp scripts/traffic_violation_analysis.ipynb

$(COLLISIONINJURYOUTPUTS) &: scripts/02_Collision_Data_injury.ipynb data/02_Collision_Data.csv scripts/monthly_injury_by_year.R
	jupyter nbconvert --to notebook --execute --output-dir=/tmp scripts/02_Collision_Data_injury.ipynb

force: test
	jupyter nbconvert --to notebook --execute --ExecutePreprocessor.kernel_name=ir --output-dir=/tmp scripts/force_analyses.ipynb
	mv outputs/force_age.png outputs/08_Force_Age.png
	mv outputs/force_race.png outputs/09_Force_Race.png

test:
	Rscript tests/test_force_helpers.R

env:
	conda env create -f environment.yml || conda env update -f environment.yml

clean :
	rm -f $(STOPOUTPUTS) $(TRAFFICOUTPUTS) $(COLLISIONINJURYOUTPUTS) $(FORCEOUTPUTS)
