# 💳 Credit Card Fraud Detection using Machine Learning in R

## 📌 Overview

This project presents a complete **Credit Card Fraud Detection System** developed in **R** using multiple supervised machine learning algorithms. The objective is to classify financial transactions as **legitimate** or **fraudulent** by analyzing historical transaction data.

The project demonstrates the complete machine learning workflow, including **data preprocessing, exploratory data analysis (EDA), feature scaling, train-test splitting, model building, performance evaluation, visualization, and fraud prediction**. Multiple classification models are trained and compared to understand their effectiveness in detecting fraudulent activities.

---

# 🎯 Project Objectives

* Detect fraudulent credit card transactions with machine learning.
* Compare the performance of different classification algorithms.
* Handle an imbalanced fraud detection dataset.
* Preprocess and normalize transaction data for improved model performance.
* Evaluate models using ROC curves and Area Under the Curve (AUC).
* Visualize model performance and important decision-making features.

---

# 📂 Dataset

The project uses the **Credit Card Fraud Detection Dataset**, which contains anonymized credit card transactions.

### Dataset Features

| Feature  | Description                                      |
| -------- | ------------------------------------------------ |
| Time     | Time elapsed between transactions                |
| Amount   | Transaction amount                               |
| V1 – V28 | PCA-transformed anonymized numerical features    |
| Class    | Target variable (0 = Legitimate, 1 = Fraudulent) |

The dataset is highly imbalanced, making fraud detection a challenging real-world classification problem.

---

# 🔄 Project Workflow

```text
Credit Card Dataset
        │
        ▼
Data Exploration
        │
        ▼
Data Cleaning
        │
        ▼
Feature Scaling
        │
        ▼
Remove Unnecessary Features
        │
        ▼
Train-Test Split (80/20)
        │
        ▼
Machine Learning Model Training
        │
        ▼
Prediction
        │
        ▼
Model Evaluation
        │
        ▼
Fraud Detection
```

---

# 📊 Data Preprocessing

Before training the machine learning models, the dataset undergoes several preprocessing steps:

* Loading transaction data
* Exploring dataset structure
* Statistical summary
* Scaling the transaction amount using normalization
* Removing the **Time** feature
* Splitting the dataset into training and testing sets
* Preparing the data for machine learning algorithms

---

# 📈 Exploratory Data Analysis (EDA)

The project performs exploratory analysis to better understand the dataset.

The analysis includes:

* Dataset dimensions
* Dataset structure
* Feature summary statistics
* Fraud vs legitimate transaction distribution
* Transaction amount statistics
* Variance and standard deviation analysis

These steps help understand data imbalance and prepare suitable preprocessing techniques.

---

# 🤖 Machine Learning Algorithms Implemented

The project compares multiple supervised learning algorithms.

## 1️⃣ Logistic Regression

Three different statistical families are implemented:

* Binomial Logistic Regression
* Gaussian Regression
* Poisson Regression

Purpose:

* Binary classification
* Fraud probability estimation
* ROC-AUC evaluation

---

## 2️⃣ Decision Tree

Implemented using the **rpart** package.

Features:

* Tree-based classification
* Easy visualization
* Rule-based prediction
* Model interpretation

---

## 3️⃣ Artificial Neural Network (ANN)

Implemented using the **neuralnet** package.

Features:

* Feed-forward neural network
* Non-linear pattern recognition
* Fraud prediction based on learned weights

---

## 4️⃣ Gradient Boosting Machine (GBM)

Implemented using the **gbm** package.

Features:

* Ensemble learning
* Boosting multiple weak learners
* Feature importance analysis
* High predictive performance

---

# 📊 Data Science Concepts Applied

This project demonstrates practical implementation of several important data science concepts:

* Data Cleaning
* Data Preprocessing
* Feature Scaling
* Exploratory Data Analysis (EDA)
* Feature Selection
* Binary Classification
* Model Training
* Prediction
* Model Evaluation
* ROC Curve Analysis
* Area Under Curve (AUC)
* Ensemble Learning
* Neural Networks

---

# 📉 Model Evaluation

The performance of each model is evaluated using:

* Receiver Operating Characteristic (ROC)
* Area Under Curve (AUC)
* Prediction Probabilities
* Classification Performance
* Decision Tree Visualization
* Feature Importance Ranking

These evaluation metrics help compare how well each model detects fraudulent transactions.

---

# 📊 Visualizations

The project generates several visual outputs including:

* Logistic Regression plots
* ROC Curves
* Decision Tree visualization
* Neural Network architecture
* Gradient Boosting performance plots
* Feature Importance graphs

These visualizations improve understanding of model behavior and prediction performance.

---

# 📚 Libraries Used

The following R libraries are used throughout the project:

* ranger
* caret
* data.table
* caTools
* pROC
* rpart
* rpart.plot
* neuralnet
* gbm

---

# 💻 Technologies Used

* R Programming
* Machine Learning
* Statistical Modeling
* Classification Algorithms
* Data Analysis
* Data Visualization

---

# 📁 Project Structure

```text
Credit-Card-Fraud-Detection/

│── creditcard.csv
│── fraud_detection.R
│── README.md
```

---

# 🚀 How to Run the Project

## Clone the Repository

```bash
git clone https://github.com/your-username/Credit-Card-Fraud-Detection.git
```

---

## Install Required Packages

```R
install.packages(c(
"ranger",
"caret",
"data.table",
"caTools",
"pROC",
"rpart",
"rpart.plot",
"neuralnet",
"gbm"
))
```

---

## Load Required Libraries

```R
library(ranger)
library(caret)
library(data.table)
library(caTools)
library(pROC)
library(rpart)
library(rpart.plot)
library(neuralnet)
library(gbm)
```

---

## Run the Project

```R
source("fraud_detection.R")
```

---

# 📌 Results

The project successfully demonstrates:

* Fraud detection using machine learning
* Data preprocessing pipeline
* Feature scaling
* Binary transaction classification
* Multiple machine learning model implementation
* Model comparison
* Fraud probability prediction
* ROC-AUC evaluation
* Decision Tree visualization
* Neural Network training
* Gradient Boosting feature analysis

---

# 💼 Real-World Applications

The techniques implemented in this project can be applied in:

* Banking Systems
* Credit Card Companies
* Digital Payment Platforms
* FinTech Applications
* Fraud Monitoring Systems
* Financial Risk Management
* Online Transaction Security
* Payment Gateway Security

---

# 🎓 Learning Outcomes

Through this project, the following concepts are demonstrated:

* Data Cleaning
* Exploratory Data Analysis (EDA)
* Feature Engineering
* Feature Scaling
* Supervised Machine Learning
* Binary Classification
* Logistic Regression
* Decision Trees
* Artificial Neural Networks
* Gradient Boosting Machines
* ROC-AUC Evaluation
* Predictive Analytics
* Fraud Detection Techniques
* Data Visualization

---

# 🔮 Future Improvements

Possible enhancements include:

* Random Forest Classifier
* XGBoost
* LightGBM
* CatBoost
* Support Vector Machine (SVM)
* Hyperparameter Optimization
* SMOTE for handling class imbalance
* K-Fold Cross Validation
* Model Deployment using Shiny
* REST API Integration
* Real-Time Fraud Detection Dashboard
* Deep Learning Models using TensorFlow or Keras

---

# 👨‍💻 Author

**Sundas Malik**

Bachelor of Data Science

**Interests:** Machine Learning, Artificial Intelligence, Data Science, Predictive Analytics, Data Mining, Financial Analytics, Fraud Detection, and Software Development.

---

# ⭐ Support

If you found this project helpful or informative, consider giving it a **⭐ Star** on GitHub. Your support is greatly appreciated!
