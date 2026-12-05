# Diabetes Health Indicators Analysis

## Project Overview

This project analyzes the Diabetes Health Indicators dataset from the 2015 Behavioral Risk Factor Surveillance System (BRFSS). The goal is to describe the distribution of diabetes status and explore patterns in diabetes status according to selected health and behavioral characteristics.

The primary outcome is diabetes status, categorized as no diabetes, prediabetes, or diabetes.

## Dataset

The analysis uses the Diabetes Health Indicators dataset, which contains 253,680 survey responses and 22 variables.

The dataset includes information on:
- Demographic characteristics
- Body mass index (BMI)
- High blood pressure and high cholesterol
- Physical activity
- Smoking
- General health
- Diabetes status

## Project Structure

```text
diabetes_project/
├── data/
│   └── diabetes_012_health_indicators_BRFSS2015.csv
├── R/
│   ├── 01_data_cleaning.R
│   ├── 02_table1.R
│   └── 03_figure1.R
├── diabetes_project.Rmd
├── diabetes_project.pdf
├── Makefile
└── README.md
```

## Analysis

The analysis is organized into three separate R scripts:

- **Data cleaning (`R/01_data_cleaning.R`):** Inspects and prepares the dataset for analysis.
- **Table 1 (`R/02_table1.R`):** Creates the descriptive table showing the distribution of diabetes status.
- **Figure 1 (`R/03_figure1.R`):** Creates a boxplot showing BMI distribution across diabetes status categories.

The final report is written in `diabetes_project.Rmd` and includes the project introduction, data and methods, descriptive summary table, and BMI boxplot.


## Required Software and Packages

- R
- RStudio
- R packages: tidyverse, knitr, kableExtra, and rmarkdown
- A LaTeX distribution for PDF generation
- GNU Make

## How to Run the Project

1. Open the project directory in RStudio.
2. Ensure the required R packages are installed.
3. Open the Terminal in the project directory.
4. Run the following command to generate the PDF report:

```bash
make
```

To remove the generated PDF:

```bash
make clean
```

## Output

The final report is generated as:

`diabetes_project.pdf`

The report includes the project introduction, data and methods, descriptive summary table, and BMI boxplot.

## Reproducibility

The analysis is organized into separate R scripts and an R Markdown report. The Makefile automates PDF generation, making the project easier to reproduce.

### Package Environment

This project uses the `renv` package to manage and keep track of the R packages required for the analysis.

To restore the package environment, open the project directory in the terminal and run:

```bash
make install
```

This command runs `renv::restore()` using the package versions recorded in `renv.lock`.

If packages are added or updated in the project, run `renv::snapshot()` in the R console to update the lockfile.


## Docker

This project is available as a public Docker image on Docker Hub:

[heeyanaik1/diabetes-health-indicators-analysis](https://hub.docker.com/r/heeyanaik1/diabetes-health-indicators-analysis)

### Available Docker tags

- `latest` — Most recent published image.
- `v1` — Version 1 release.

### Build the Docker image

From the project root directory, run:

```bash
docker build --platform linux/amd64 -t heeyanaik1/diabetes-health-indicators-analysis:latest .
```

### Run the automated report

Make sure Docker Desktop is running. From the project root directory, run:

```bash
make report
```

This Make target runs the public Docker image and mounts the local `report/` directory into the container. Docker automatically downloads the image from Docker Hub if it is not already available locally.

When the command finishes, the generated PDF report will be available at:

```text
report/diabetes_project.pdf
```

The `report/` directory is created automatically if it does not exist.

### Pull the Docker image manually

To download the latest image:

```bash
docker pull heeyanaik1/diabetes-health-indicators-analysis:latest
```

To download the version 1 release:

```bash
docker pull heeyanaik1/diabetes-health-indicators-analysis:v1
```

**Note:** The Docker image is built for the `linux/amd64` platform. The Make target specifies this platform when running the container.