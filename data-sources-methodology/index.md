---
layout: default
title: Data Sources and Methodology
description: Integrating aviation and weather datasets, developing a relational SQL database, and applying analytical and machine learning methods to investigate flight delays.
---

# Database Development & Analytical Methodology

Our research integrates five years of publicly available aviation and weather data from the Bureau of Transportation Statistics (BTS), Federal Aviation Administration (FAA), and National Oceanic and Atmospheric Administration (NOAA). We designed a centralized relational SQL database to combine these sources and support large-scale analysis. Using Python, we conducted data cleaning, quality control, and exploratory data analysis before developing separate arrival and departure delay models. Our analytical approach included logistic regression, K-means clustering, and XGBoost, with chronological training and testing periods and pre-departure predictor restrictions to reduce the risk of data leakage.
