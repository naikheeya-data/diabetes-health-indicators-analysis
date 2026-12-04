
.PHONY: all clean install report

all: diabetes_project.pdf

diabetes_project.pdf: diabetes_project.Rmd R/01_data_cleaning.R R/02_table1.R R/03_figure1.R data/diabetes_012_health_indicators_BRFSS2015.csv
	Rscript -e "rmarkdown::render('diabetes_project.Rmd', output_format = 'pdf_document')"

install:
	Rscript -e "renv::restore()"

clean:
	rm -f diabetes_project.pdf

report:
	mkdir -p report
		docker run --platform linux/amd64 --rm -v "$$(pwd)/report:/home/rstudio/project/report" heeyanaik1/diabetes-health-indicators-analysis:latest
		
		
		