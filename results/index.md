---
layout: default
title: Results
description: Presenting exploratory findings, predictive model performance, and key insights into flight delays at San Diego International Airport.
---

# Research Findings & Results

Our analysis of five years of historical flight data revealed several patterns in flight delays at San Diego International Airport. Through data visualization and predictive modeling, we identified important relationships between flight scheduling characteristics, seasonal trends, and delay outcomes.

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

Our exploratory analysis revealed several notable patterns:

- **Time of Day:** Early-morning flights generally experienced fewer delays, while evening flights had higher delay rates.
- **Seasonality:** Delays increased during busy travel periods, particularly summer and the winter holidays.
- **Weather:** Rainy days and higher wind speeds were associated with increased flight delays.
- **Flight Characteristics:** Delay rates varied across airlines, routes, and flight segments.

---

## Predictive Model Performance

We developed separate models for arriving and departing flights to predict delays of 15 minutes or more.

XGBoost outperformed logistic regression on our final 2025 test data, although improvements were modest. Scheduled hour consistently emerged as an important predictor across our models.

Despite testing multiple approaches, accurately predicting flight delays remained challenging, with F1 scores around 0.44.

---

## Conclusion

Our research highlights the complexity of flight delays at San Diego International Airport. Scheduling patterns, seasonal travel activity, and weather conditions were all associated with differences in historical delay rates.

Although predicting delays remains challenging, our findings demonstrate how combining aviation datasets, data visualization, and machine learning can provide valuable insights into airport operations and flight performance.

Future research could expand this analysis to additional airports and explore additional factors influencing flight delays.
