# 📈 Thai Gold Price Forecasting (Time Series Analysis)

This repository contains an R-based Time Series Analysis pipeline designed to forecast the domestic price of Thai Gold Bars (ราคาทองคำแท่ง). By leveraging historical price data and statistical forecasting techniques, this project aims to identify underlying trends and predict future price movements to support data-driven investment analysis.

## 🛠️ Tools & Libraries Used

* **Language:** R
* **Time Series & Forecasting:** `forecast`, `fpp2`, `tseries`, `TTR`
* **Unit Root Testing:** `urca`
* **Data Visualization:** `ggplot2`

---

## ⚙️ Project Workflow & Methodology

The analysis and forecasting pipeline, contained in the `thai-gold-price-forecasting.r` script, follows a structured time series methodology:

### 1. Data Preparation
* **Dataset:** Historical monthly prices of Thai Gold (weight of 1 Baht) from the year 2014 (2557 BE) to 2023 (2566 BE).
* **Data Formatting:** The raw CSV data is cleaned (removing commas from numeric strings) and converted into an R Time Series object (`ts()`) with a frequency of 12 (monthly data).
* **Train-Test Split:** The dataset is divided into a training set (2014 to 2021) for model building and a test set (2022 onwards) for evaluating prediction accuracy.

### 2. Exploratory Data Analysis (EDA)
* Utilizing `ggplot2` and `autoplot()` to visualize historical price trends, identifying long-term upward trajectories, seasonality, and structural breaks in the Thai gold market.

### 3. Forecasting Models
The project implements and compares foundational time series forecasting methods:
* **Time Series Decomposition & Mean Forecasting:** Deconstructing the time series into trend and seasonal components, and applying a mean forecasting method (`meanf()`) for a 24-month horizon.
* **Simple Moving Average (SMA):** Utilizing the `SMA()` function from the `TTR` package with a rolling window (n=3) to smooth out short-term price fluctuations and highlight longer-term trends.

### 4. Model Evaluation & Diagnostics
To ensure the statistical validity of the models, the following diagnostic checks are performed:
* **Residual Analysis:** Checking if the forecasting errors (residuals) resemble white noise using `checkresiduals()`.
* **Normality Testing:** Applying the Shapiro-Wilk test (`shapiro.test()`) to verify the normal distribution of residuals.
* **Autocorrelation Testing:** Using the Box-Ljung test to ensure there is no significant autocorrelation left in the residuals.
* **Accuracy Metrics:** Calculating standard forecasting error metrics (such as RMSE, MAE, and MAPE) using the `accuracy()` function against the out-of-sample test set.

---

## 📈 Key Insights
* The project successfully creates a baseline predictive model for Thai gold prices.
* By visualizing the forecasts against actual test data using `autoplot()`, users can visually assess the reliability of the Moving Average and Mean forecast approaches in highly volatile commodity markets. 
* The diagnostic tests confirm whether the applied models successfully captured the systematic patterns within the historical data, leaving only random noise.

---
