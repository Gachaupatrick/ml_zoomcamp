# In-App Promo & Retail Media Conversion Predictor

Predict session-level binary conversion probability (`1 = Converted / Added to Basket`, `0 = Ignored`) for sponsored **Brand Ads (FMCGs)** and **Partner Ads (SMEs)** to maximize **Return on Ad Spend (ROAS)** and incremental gross margin while minimizing unnecessary discount erosion.

---

## Business Problem & Objectives

* **Domain:** Monetization, GMV & Growth Marketing
* **Objective:** Estimate the likelihood that a user converts on an in-app promotional placement or sponsored ad within a session.
* **Key Trade-offs:**
  * Maximize **ROAS** and incremental gross margin by prioritizing high-propensity placements.
  * Minimize **discount erosion** by avoiding unnecessary markdowns on users likely to convert organically.

---

## Dataset

This project supports either of the following structured Kaggle datasets:

1. **Retail Sales Promotions & Demand Forecasting** (`jayjoshi37`)
   * Structured retail promotion records including pricing, discount depth, promo flags, category, inventory levels, and units sold.
2. **Instacart Market Basket Analysis**
   * User-product reorder sequences engineered into a binary promotional uplift/conversion target.

*Note: Raw datasets are not committed to this repository. Download them from Kaggle and place them in `data`.*

---

## Target Definition & Feature Engineering

* **Target Variable (`converted`):**
  * `1` — User converted / added the promoted item to basket during the session.
  * `0` — Ad / promotion was ignored.
* **Planned / Implemented Features:**
  * Pricing & discount depth (e.g., % discount, price vs. category average)
  * Promotion flags & placement type (Brand Ad vs. Partner Ad)
  * Product category & inventory availability
  * Historical reorder / session behavior (if using Instacart)

---

## Project Structure

```text
├── data/
│   ├── raw/                 # Downloaded Kaggle CSV files (gitignored)
│   └── processed/           # Cleaned & feature-engineered datasets
├── notebooks/
│   ├── 01_eda.ipynb         # Exploratory data analysis
│   ├── 02_features.ipynb    # Feature engineering & target construction
│   └── 03_modeling.ipynb    # Model training, tuning & evaluation
├── src/
│   ├── preprocess.py        # Data cleaning pipeline
│   ├── train.py             # Training & cross-validation script
│   └── evaluate.py          # Metrics & threshold optimization
├── requirements.txt
└── README.md