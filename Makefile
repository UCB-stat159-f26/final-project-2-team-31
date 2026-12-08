STOPOUTPUTS = outputs/01_Berkeley_Violations.png \
          outputs/02_NonBerkeley_Violations.png \
          outputs/03_Berkeley_Stop_Outcome.png \
          outputs/04_NonBerkeley_Stop_Outcome.png

.PHONY : all clean env

all : $(STOPOUTPUTS)

env:
	conda env create -f environment.yml || conda env update -f environment.yml

$(STOPOUTPUTS) &: scripts/01_Stop_Data_Analysis_Real.ipynb data/01_Stop_Data.csv
	jupyter nbconvert --to notebook --execute --output-dir=/tmp scripts/01_Stop_Data_Analysis_Real.ipynb

clean :
	rm -f $(STOPOUTPUTS)

