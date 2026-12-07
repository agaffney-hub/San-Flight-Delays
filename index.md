---
layout: default
title: Home
description: Exploring flight delays at San Diego International Airport.
---

<section class="home-intro">

  <h1>A Look into Flight Delays at San Diego International Airport</h1>

  <p>
    San Diego International Airport (SAN) is the busiest single-runway
    commercial airport in the United States, serving more than 25 million
    passengers annually. Its limited runway capacity, overnight departure
    curfew, and growing passenger demand create unique operational
    challenges that make understanding flight delays particularly important.
  </p>

  <p>
    This project combines five years of historical aviation, aircraft,
    and weather data from the BTS, FAA, and NOAA to investigate factors
    associated with flight delays at SAN. Using database development,
    exploratory data analysis, and machine learning, we examine historical
    delay patterns and explore the potential to predict flights arriving
    at or departing from SAN more than 15 minutes late.
  </p>

</section>

<section class="video-section">

  <h2>Project Presentation</h2>

  <p>
    Watch our presentation for an overview of the research,
    analytical approach, key findings, and machine learning models.
  </p>

  <div class="video-container">
    <iframe
      src="https://www.youtube-nocookie.com/embed/2nAt4O3sTpI"
      title="San Diego Airport Flight Delay Analysis Presentation"
      loading="lazy"
      allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share"
      referrerpolicy="strict-origin-when-cross-origin"
      allowfullscreen>
    </iframe>
  </div>

</section>


<section class="explore-section">

  <h2>Explore the Project</h2>

  <div class="card-grid">

    <!-- Project Overview -->
    <a class="card home-card" href="{{ '/overview/' | relative_url }}">
      <span class="card-icon" aria-hidden="true">
        <svg viewBox="0 0 24 24">
          <path d="M2 16l8-4V4.5a2 2 0 0 1 4 0V12l8 4v2l-8-2-2 4-2-1-2-3-6 2z"/>
        </svg>
      </span>
      <span class="card-category">01 · Background & Objectives</span>
      <h3>Project Overview</h3>
      <p>Research background, objectives, and problem statement.</p>

      <div class="card-preview">
        <p>
          Explore the operational challenges at San Diego International
          Airport, the motivation behind the research, and the questions
          guiding our investigation.
        </p>
        <span class="card-link">Explore Project Overview →</span>
      </div>
    </a>

    <!-- Data & Methodology -->
    <a class="card home-card" href="{{ '/data-sources-methodology/' | relative_url }}">
      <span class="card-icon" aria-hidden="true">
        <svg viewBox="0 0 24 24">
          <ellipse cx="12" cy="5" rx="8" ry="3"/>
          <path d="M4 5v14c0 1.7 3.6 3 8 3s8-1.3 8-3V5"/>
          <path d="M4 12c0 1.7 3.6 3 8 3s8-1.3 8-3"/>
        </svg>
      </span>
      <span class="card-category">02 · Data & Analysis</span>
      <h3>Data & Methodology</h3>
      <p>Data sources, database design, and analytical methods.</p>

      <div class="card-preview">
        <p>
          Learn about the BTS, FAA, and NOAA datasets, relational
          database development, data preparation, and analytical
          approaches used throughout the project.
        </p>
        <span class="card-link">Explore Data & Methodology →</span>
      </div>
    </a>

    <!-- Results -->
    <a class="card home-card" href="{{ '/results/' | relative_url }}">
      <span class="card-icon" aria-hidden="true">
        <svg viewBox="0 0 24 24">
          <path d="M4 20V10h4v10"/>
          <path d="M10 20V4h4v16"/>
          <path d="M16 20v-7h4v7"/>
          <path d="M2 20h20"/>
        </svg>
      </span>
      <span class="card-category">03 · Findings & Models</span>
      <h3>Results</h3>
      <p>Interactive dashboards, key findings, and model performance.</p>

      <div class="card-preview">
        <p>
          Explore flight delay patterns, interactive visualizations,
          exploratory data analysis, and machine learning results
          investigating significant departure delays.
        </p>
        <span class="card-link">Explore Results →</span>
      </div>
    </a>

    <!-- Meet the Team -->
    <a class="card home-card" href="{{ '/team/' | relative_url }}">
      <span class="card-icon" aria-hidden="true">
        <svg viewBox="0 0 24 24">
          <circle cx="9" cy="8" r="3.5"/>
          <path d="M2 20v-1.5a7 7 0 0 1 14 0V20z"/>
          <path d="M16 5.5a3.5 3.5 0 0 1 0 6.8"/>
          <path d="M18 14a5 5 0 0 1 4 4.5V20h-3"/>
        </svg>
      </span>
      <span class="card-category">04 · Project Contributors</span>
      <h3>Meet the Team</h3>
      <p>Team members and individual project contributions.</p>

      <div class="card-preview">
        <p>
          Meet the SD Crew and learn about each member's background,
          relevant experience, and contributions to the flight
          delay analysis.
        </p>
        <span class="card-link">Meet the Team →</span>
      </div>
    </a>

  </div>

</section>