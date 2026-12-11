STOPOUTPUTS = outputs/01_Berkeley_Violations.png \
          outputs/02_NonBerkeley_Violations.png \
          outputs/03_Berkeley_Stop_Outcome.png \
          outputs/04_NonBerkeley_Stop_Outcome.png

TRAFFICOUTPUTS = outputs/05_Traffic_Violation_Comparison.png

COLLISIONINJURYOUTPUTS = outputs/06_Collision_Injury_Across_Time.png \
                        outputs/07_Collision_Injury_and_Objects.png

FORCEOUTPUTS = outputs/08_Force_Age.png outputs/09_Force_Race.png

.PHONY : all clean env test

all : $(STOPOUTPUTS) $(TRAFFICOUTPUTS) $(COLLISIONINJURYOUTPUTS) $(FORCEOUTPUTS)

$(STOPOUTPUTS) &: scripts/01_Stop_Data_Analysis.ipynb data/01_Stop_Data.csv scripts/08_stop_residency_summary.r
	jupyter nbconvert --to notebook --execute --output-dir=/tmp scripts/01_Stop_Data_Analysis.ipynb

$(TRAFFICOUTPUTS) &: scripts/04_Traffic_Collision_Violation_Analysis.ipynb \
                    scripts/10_traffic_violation_functions.r \
                    data/01_Stop_Data.csv \
                    data/02_Collision_Data.csv
	jupyter nbconvert --to notebook --execute --output-dir=/tmp scripts/04_Traffic_Collision_Violation_Analysis.ipynb

$(COLLISIONINJURYOUTPUTS) &: scripts/02_Collision_Data_Injury_Analysis.ipynb data/02_Collision_Data.csv scripts/07_monthly_injury_by_year.r
	jupyter nbconvert --to notebook --execute --output-dir=/tmp scripts/02_Collision_Data_Injury_Analysis.ipynb

$(FORCEOUTPUTS) &: scripts/03_Force_Analysis.ipynb data/03_Use_of_Force.csv scripts/05_force_helpers.r
	jupyter nbconvert --to notebook --execute --output-dir=/tmp scripts/03_Force_Analysis.ipynb

test :
	cd scripts && Rscript 06_test_force_helpers.r
	cd scripts && Rscript 09_test_stop_residency_summary.r
	cd scripts && Rscript 11_test_traffic_violation_functions.r
	cd scripts && Rscript 12_test_monthly_injury_by_year.r

env:
	conda env create -f environment.yml || conda env update -f environment.yml

clean :
	rm -f $(STOPOUTPUTS) $(TRAFFICOUTPUTS) $(COLLISIONINJURYOUTPUTS) $(FORCEOUTPUTS)
