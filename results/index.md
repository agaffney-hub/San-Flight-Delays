---
layout: default
title: Results
description: Presenting exploratory findings, predictive model performance, and key insights into flight delays at San Diego International Airport.
---

---
layout: default
title: Results
description: Explore historical flight delay patterns, predictive model performance, and weather associations at San Diego International Airport.
---

# Research Findings & Results

Our analysis of historical flight data from 2020–2025 revealed several patterns associated with delays at San Diego International Airport (SAN). Through exploratory analysis, clustering, and predictive modeling, we examined how scheduling characteristics, seasonal activity, and weather conditions relate to flight delays.

---

## Interactive Dashboard

Explore our interactive Power BI dashboard to examine flight delay patterns across airlines, routes, scheduling periods, and other characteristics at SAN.

<div class="powerbi-container">
  <iframe
    title="CapstoneBDA600-DASHBOARD"
    src="https://app.powerbi.com/view?r=eyJrIjoiMzYyMTJkNzEtYzEyNS00YmZjLWI0MDUtNDQ2NGNmYjQxZjZjIiwidCI6Ijk2NzNlOWE4LWFhNTctNDQ2MS05MzM2LTVmZDNmMDAzNGUxOCIsImMiOjZ9"
    frameborder="0"
    allowFullScreen="true">
  </iframe>
</div>

---

## Key Findings

Our exploratory analysis identified several recurring patterns in historical flight delays:

- **Time of Day:** Early-morning flights generally experienced fewer delays, while delay rates increased throughout the day, with higher rates during evening hours.
- **Seasonality:** Delays were more common during busy travel periods, particularly summer and the winter holidays.
- **Airlines and Routes:** Delay rates varied across airlines, routes, and days of the week.
- **Weather:** Flights on days with recorded precipitation and higher wind speeds generally experienced higher delay rates.

---

## Predictive Model Performance

We developed separate arrival and departure models to predict flights delayed by 15 minutes or more. Logistic regression served as our baseline model, while XGBoost was tested to evaluate whether a more complex approach could improve predictions.

XGBoost outperformed logistic regression on our final 2025 test data for both arrivals and departures, although the improvements were modest. Scheduled hour consistently emerged as an important predictor across the models.

Despite testing different model configurations and classification thresholds, predictive performance remained limited, with F1 scores around 0.44. These results highlight the difficulty of accurately identifying delayed flights using the available scheduling characteristics.

---

## Flight Clustering Results

K-means clustering identified groups of flights with substantially different historical delay rates. Our analysis produced seven departure clusters and two arrival clusters.

Although these groups revealed meaningful differences in historical delay patterns, adding cluster membership to the logistic regression models produced negligible improvements in predictive performance. Clustering therefore provided additional exploratory insights rather than improving the final predictive models.

---

## Weather Analysis

Our secondary analysis examined how daily precipitation, wind speed, and temperature related to arrival and departure delays.

Two notable patterns emerged:

- **Precipitation:** Arrival delay rates increased from 20.01% on days without recorded precipitation to 25.56% on days with precipitation. Departure delay rates increased from 17.98% to 22.10%.
- **Wind Speed:** The highest observed delay rates occurred under high wind conditions, reaching 37.52% for arrivals and 30.32% for departures.

Temperature showed a less consistent relationship with delays. These findings should be interpreted with caution because the weather data contained daily measurements rather than conditions recorded at individual flight times. Weather variables were not included in our primary predictive models.

---

## Conclusion

Our findings demonstrate that flight delays at SAN are associated with several factors, particularly scheduled time, seasonal travel patterns, and weather conditions. Although XGBoost provided modest improvements over logistic regression, predicting delays remained challenging, with F1 scores around 0.44.

Overall, this project demonstrates how integrating publicly available aviation and weather data with exploratory analytics and machine learning can provide insight into flight delay patterns and support further research into airport operations.