---
layout: default
title: Data & Methodology
description: Exploring the aviation, aircraft, and weather datasets, database design, and analytical methods used to investigate flight delays at San Diego International Airport.
---

# Data Sources & Methodology

Our project integrates publicly available aviation, aircraft, and weather datasets to investigate flight delays at San Diego International Airport. By combining information from multiple sources into a centralized relational database, we developed a foundation for large-scale exploratory analysis and predictive modeling.

---

## 1. Data Sources

Our research uses three primary sources: the Bureau of Transportation Statistics (BTS), Federal Aviation Administration (FAA), and Meteostat. Together, these datasets provide historical flight performance, aircraft information, and weather observations relevant to SAN.

For field definitions, data types, and known dataset issues, see the
[Data Dictionary]({{ '/data-sources-methodology/data-dictionary/' | relative_url }}).

<div class="team-grid">
  <article class="team-card">
    <h2>Flight Data – BTS</h2>
    <p>Historical airline performance data, including flight times, routes, airlines, and reported delays. We used the On-Time Performance database for domestic flights at SAN between 2020 and 2025.</p>
    <a href="https://www.transtats.bts.gov/DL_SelectFields.aspx?gnoyr_VQ=FGJ&QO_fu146_anzr=b0-gvzr">Access BTS Flight Data</a>
  </article>

  <article class="team-card">
    <h2>Weather Data – Meteostat</h2>
    <p>Historical weather observations, including precipitation and wind speed, used to investigate relationships between weather and flight delays.</p>
    <a href="https://meteostat.net/en/station/72290?t=2026-10-01/2026-10-31">Access Meteostat Weather Data</a>
  </article>

  <article class="team-card">
    <h2>Aircraft Data – FAA</h2>
    <p>Aircraft registration information used to supplement flight records with aircraft characteristics.</p>
    <a href="https://www.faa.gov/licenses_certificates/aircraft_certification/aircraft_registry/releasable_aircraft_download">Access FAA Aircraft Registry</a>
  </article>
</div>

---

## 2. Database Design

A centralized relational SQL database was designed to connect flight records, aircraft information, and supporting datasets. An Entity-Relationship Diagram (ERD) illustrates the database structure and relationships between tables.

<div class="team-grid team-grid-single">
  <article class="team-card">
    <img src="{{ '/assets/graphics/ERD-dbdiagramio.png' | relative_url }}" alt="ERD Diagram">
    <h2>ERD Diagram</h2>
  </article>
</div>

For field definitions, data types, and known dataset issues, see our
[folder with our documented design steps here](https://github.com/agaffney-hub/San-Flight-Delays/tree/main/data-sources-methodology/Queries-for-DB-creation).
Queries-for-DB-creation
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

<div class="team-grid team-grid-single">
  <article class="team-card">
    <img src="{{ '/assets/graphics/DataStructureOverview.png' | relative_url }}" alt="Data Structure Overview">
    <h2>Data Structure Overview</h2>
  </article>
</div>

---

## 4. Analytical Methodology

Python was used for exploratory data analysis, statistical investigation, and predictive modeling.

<div class="team-grid">
  <article class="team-card">
    <h2>Exploratory Data Analysis</h2>
    <p>Examined flight delay patterns across scheduling characteristics, airlines, routes, and aircraft information. Weather conditions were examined separately through secondary analysis.</p>
  </article>

  <article class="team-card">
    <h2>Logistic Regression</h2>
    <p>Developed separate classification models for arrival and departure delays of 15 minutes or more.</p>
  </article>

  <article class="team-card">
    <h2>K-Means Clustering</h2>
    <p>Grouped flights with similar scheduled characteristics to examine differences in historical delay rates.</p>
  </article>

  <article class="team-card">
    <h2>XGBoost</h2>
    <p>Evaluated a machine learning approach to identify nonlinear relationships and improve delay predictions.</p>
  </article>

  <article class="team-card">
    <h2>Model Evaluation</h2>
    <p>Used chronological training, validation, and testing periods to evaluate performance on future flight data. Metrics included ROC-AUC, precision, recall, and F1-score.</p>
  </article>
</div>

---

## 5. Python Analysis Notebook

Explore the Python notebook containing the project's exploratory analysis, visualizations, and predictive modeling.

[View Notebook on GitHub](https://github.com/agaffney-hub/San-Flight-Delays/tree/main/data-sources-methodology/BDA_600_EDA_+_Models.ipynb) · [Open in Google Colab](https://drive.google.com/file/d/1nqHzAJwruDY6OwPoAO8Phx6IM5jp1wPS/view?usp=sharing)