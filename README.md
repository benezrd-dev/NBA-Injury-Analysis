# Predicting NBA Recovery Timelines: A Data-Driven Approach
**Course:** Introduction to Data Science

## Project Overview
This repository contains the R scripts used to analyze NBA injury recovery timelines. We engineered a 15 variable dataset and utilized Poisson and Logistic regression models to predict expected games missed based on player demographics, workload, and playoff context.

## Reproducibility Instructions
To replicate this analysis end to end, please follow these instructions carefully:

### 1. Prerequisites
You must have R and RStudio installed. The following R packages are required to run the scripts:
* `tidyverse`
* `broom`

### 2. Data Placement 
1. Download `NBA_Injuries_Enriched.csv` from the external data folder provided in the final report PDF.
2. Create a folder named `data/` in the root directory of this repository.
3. Place the downloaded `.csv` file directly inside the `data/` folder.

### 3. Running the Code
1. Open the R project environment.
2. Open the main analysis script: `analysis_script.R`.
3. Run the script. It will load the data from the `data/` folder, execute both Generalized Linear Models, and output the final tailored `.png` visualization files directly into your working directory.
