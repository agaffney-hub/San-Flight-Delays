---
layout: default
title: Data & Methodology
description: Exploring the aviation, aircraft, and weather datasets, database design, and analytical methods used to investigate flight delays at San Diego International Airport.
---

# Data Sources & Methodology

Our project integrates publicly available aviation, aircraft, and weather datasets to investigate flight delays at San Diego International Airport. By combining information from multiple sources into a centralized relational database, we developed a foundation for large-scale exploratory analysis and predictive modeling.

---

## 1. Data Sources

Our research incorporates data from three primary sources: the Bureau of Transportation Statistics (BTS), Federal Aviation Administration (FAA), and Meteostat. These datasets provide historical flight performance, aircraft information, and weather observations relevant to flight activity at SAN.

### Flight Data – Bureau of Transportation Statistics (BTS)

The BTS provides historical airline performance data, including scheduled and actual departure and arrival times, flight routes, airlines, and reported delays.

We used the On-Time Performance database to examine domestic flights arriving at and departing from San Diego International Airport between 2020 and 2025.

[Access BTS Flight Data](https://www.transtats.bts.gov/DL_SelectFields.aspx?gnoyr_VQ=FGJ&QO_fu146_anzr=b0-gvzr)

### Weather Data – Meteostat

Historical weather observations were obtained through Meteostat to investigate relationships between weather conditions and flight delays. Weather variables included precipitation, wind speed, and other recorded atmospheric conditions.

[Access Meteostat Weather Data](https://meteostat.net/en/station/72290?t=2026-10-01/2026-10-31)

### Aircraft Data – Federal Aviation Administration (FAA)

The FAA provides aircraft registration information that helped supplement our flight records with aircraft characteristics.

[Access FAA Aircraft Registry](https://www.faa.gov/licenses_certificates/aircraft_certification/aircraft_registry/releasable_aircraft_download)

---

## 2. Database Design

To combine information from multiple sources, we designed a centralized relational SQL database. This structure allowed us to organize flight records, aircraft information, and weather observations into related tables for efficient querying and analysis.

Our database design used an Entity-Relationship Diagram (ERD) to illustrate the relationships between datasets and establish a consistent structure for integrating information.

[Insert Entity-Relationship Diagram Here]

---

## 3. Data Preparation

After integrating our datasets, we performed data cleaning and quality control to prepare the information for analysis.

Key preparation steps included:

- Removing canceled and diverted flights from the modeling dataset.
- Reviewing duplicate records and invalid measurements.
- Evaluating missing values and incomplete aircraft information.
- Investigating extreme delay observations.
- Creating binary indicators for flights delayed by 15 minutes or more.
- Separating arriving and departing flights for independent analysis.

These steps helped establish a consistent dataset for exploratory analysis and predictive modeling.

---

## 4. Analytical Methodology

We used Python to conduct exploratory data analysis and develop predictive models. Our research incorporated several analytical techniques to investigate flight delay patterns and evaluate predictive performance.

### Exploratory Data Analysis

We examined relationships between flight delays and scheduling characteristics, airlines, routes, aircraft information, and weather conditions.

### Logistic Regression

We developed separate binary logistic regression models for arriving and departing flights to predict delays of 15 minutes or more.

### K-Means Clustering

We applied K-means clustering to identify groups of flights with similar scheduled characteristics and investigate differences in historical delay rates.

### XGBoost

We implemented XGBoost classification models to explore whether nonlinear relationships and interactions could improve flight delay predictions.

### Model Evaluation

We used chronological training, validation, and testing periods to evaluate model performance on future flight data. Evaluation metrics included ROC-AUC, precision, recall, and F1 scores.

---

## Research Workflow

Our overall process followed four stages:

1. **Data Collection:** Gathered aviation, aircraft, and weather datasets.
2. **Database Integration:** Designed and populated a centralized relational SQL database.
3. **Data Preparation & Analysis:** Cleaned, validated, and explored the integrated datasets.
4. **Predictive Modeling:** Developed and evaluated machine learning models to investigate flight delays.
