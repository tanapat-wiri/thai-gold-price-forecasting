# Time Series Forecasting of Thai Gold Prices

## 📌 Overview
This repository contains my academic project for the *Forecasting* course at KMUTT. The study focuses on analyzing the behavior of Thai gold bar prices and evaluating the effectiveness of traditional time series models in predicting highly volatile economic assets.

## 🎯 Objective
To analyze and forecast monthly gold bar prices in Thailand (2014-2023) to understand price behaviors, assess model limitations, and support data-driven investment planning.

## 📊 Dataset
* **Data:** Monthly gold bar prices in Thailand.
* **Timeframe:** 120 months (January 2014 - December 2023).

## 🛠️ Methodology & Tech Stack
* **Language:** R
* **Statistical Diagnostics:** Conducted rigorous assumption testing including Sign test, Kruskal-Wallis, Ljung-Box, and Shapiro-Wilk (White noise and Normal distribution testing).
* **Modeling:** Developed and compared univariate forecasting models, primarily focusing on **Time Series Decomposition** and **Simple Moving Average (SMA)**.

## 📈 Key Results & Economic Insights
* **Model Evaluation:** Evaluated forecasting performance using RMSE, achieving **2,916.96** with the SMA model.
* **Critical Insights:** The diagnostic tests (showing non-normal distribution and lack of white noise) revealed the limitations of traditional univariate statistical models for this specific asset. The study concluded that gold prices are heavily influenced by complex external **macroeconomic factors**—such as global monetary policies and safe-haven asset demand—which cannot be fully captured by historical price data alone.

## 📁 Repository Structure
* `/code`: Contains the R scripts for statistical testing and time series modeling.
* `/report`: Contains the full academic project report (PDF).
