📘 Overview

This project predicts the price range of mobile phones using machine learning models built in R.
The dataset includes various mobile specifications (RAM, battery power, screen size, etc.) and a target label — price_range (0–3), representing increasing price categories.

The goal is to identify which algorithm best predicts the price range and then use the best-performing model to predict the price range for a new mobile.

🧾 Dataset

Source: Kaggle Mobile Price Classification Dataset

Target variable:

price_range → categorical (0 = low cost, 1 = medium cost, 2 = high cost, 3 = very high cost)

Features include:

battery_power, ram, px_height, px_width, int_memory, mobile_wt, clock_speed, talk_time, etc.

Binary features like four_g, three_g, dual_sim, touch_screen, wifi, etc.

⚙️ Steps Performed
1. Data Preprocessing

Loaded the dataset and checked for missing values and duplicates

Converted price_range into a factor (for classification)

Scaled all numeric features using z-score normalization

2. Data Visualization

Distribution of price_range using bar plots

Correlation matrix using ggcorrplot

Scatter plot between RAM and price_range

3. Model Training

Three machine learning models were trained:

K-Nearest Neighbors (KNN)

Naive Bayes

Decision Tree

4. Model Evaluation

Each model’s performance was measured using Accuracy and Confusion Matrix from the caret package.

Model	Accuracy
KNN	~0.50
Naive Bayes	~0.83
Decision Tree	~0.80

🏆 Best Model: Naive Bayes with an accuracy of 82.6%

🔍 Prediction Example

A sample new mobile is created as input:

new_mobile <- data.frame(
  battery_power = 2500,
  blue = 1,
  clock_speed = 1.5,
  dual_sim = 1,
  fc = 12,
  four_g = 1,
  int_memory = 32,
  m_dep = 0.5,
  mobile_wt = 150,
  n_cores = 4,
  pc = 13,
  px_height = 800,
  px_width = 1200,
  ram = 3000,
  sc_h = 12,
  sc_w = 6,
  talk_time = 12,
  three_g = 1,
  touch_screen = 1,
  wifi = 1
)
prediction <- predict(nb_model, newdata = new_mobile)
print(prediction)


Output:

Predicted Price Range: 2


(Price range: 0 – 3 → from low to high)
