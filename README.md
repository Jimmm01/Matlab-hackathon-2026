# PREDICTING DIABETES MELLITUS WITH MATLAB

**MathWorks Workshop & Hackathon 2026**  
**Group 7**

---

## 1. Project Overview

Diabetes Mellitus is a chronic health condition that affects how the body regulates blood glucose levels. Early identification of individuals who may be at risk—especially upon admission to an Intensive Care Unit (ICU)—is important because it supports timely medical assessment and appropriate healthcare intervention.

This project focuses on developing a leakage-free machine learning pipeline using MATLAB to predict diabetes mellitus status (`diabetes_mellitus`) from ICU clinical data.

By applying structured data preprocessing, stratified splitting, ensemble machine learning algorithms, and classification evaluation techniques, the project identifies a suitable predictive model and assesses its performance on unseen data.

The project is developed as part of the **MathWorks Workshop & Hackathon 2026**.

## 2. Project Objectives

The main objectives of this project are to:

- Explore and understand the provided WiDS 2021 clinical dataset.
- Identify and handle missing or unsuitable data without data leakage.
- Prepare the dataset for machine learning in MATLAB.
- Develop and compare multiple classification models using MATLAB's Classification Learner App.
- Evaluate model performance using classification metrics beyond overall accuracy (Precision, Recall, F1-score, and Confusion Matrix).
- Select the most suitable model based on the evaluation results.

## 3. Team Members

**Group 7**

| No. | Name |
|---|---|
| 1 | Alvin Shah |
| 2 | Irfan Hazim |
| 3 | Muhammad Naufal |
| 4 | Swetta |
| 5 | Wan Nur Hijannah |

## 4. Dataset Description

The project uses the WiDS Datathon 2021 ICU clinical dataset supplied for the hackathon.

### Dataset Information

| Description | Details |
|---|---|
| Training dataset | `TrainingWiDS2021.csv` |
| Unlabeled test dataset | `UnlabeledWiDS2021.csv` |
| Number of training records | 130,157 (80% Train: 104,126 / 20% Holdout: 26,031) |
| Original input features | 180 (reduced to 143 clean predictors after preprocessing) |
| Target variable | `diabetes_mellitus` |
| Target classes | `0` (No Diabetes Mellitus) and `1` (Diabetes Mellitus, ~21.6%) |
| Missing values | Present across clinical lab and vital sign features |

### Data Preprocessing (`cleanScript.m`)

The preprocessing pipeline prevents data leakage by separating structural cleanup from post-split imputation:

1. **ID Removal:** Drops non-predictive ID columns (`Var1`, `hospital_id`, `icu_id`) from both sets, and drops `encounter_id` from the training set so the model does not memorize rows (while keeping `encounter_id` in the unlabeled test set for submission mapping).
2. **Missing-Value Column Filtering (>80% Cutoff):** Computes missing percentages on the training set only and removes columns with more than **80% missing values** from both datasets (while always keeping `diabetes_mellitus`).
3. **Categorical Standardization:** Converts text/categorical columns to strings and replaces missing or blank entries with `"Missing"`.
4. **Stratified 80/20 Holdout Split:** Splits the cleaned labelled dataset (`rng(42)`, `cvpartition`) into **80% training** (`TrainSplit`, 104,126 rows) and **20% held-out labelled testing** (`TestLabelledSplit`, 26,031 rows).
5. **Post-Split Leakage-Free Imputation & Cleanup:** Fits numeric column medians strictly on `TrainSplit` and applies those exact medians to `TrainSplit`, `TestLabelledSplit`, and `TestV2`; removes any zero-variance (constant) numeric columns; and verifies `0` remaining missing values across all 143 predictors.

## 5. Methodology

The project follows a structured machine learning classification workflow.

### Step 1: Data Exploration

The dataset is inspected to understand its dimensions, feature types, class imbalance (~21.6% positive cases), and missing-value percentages across columns.

### Step 2: Data Preprocessing

`cleanScript.m` cleans IDs, drops >80%-missing columns, standardizes categorical text, performs a stratified 80/20 split, and applies leakage-free median imputation before exporting ready-to-train CSVs.

### Step 3: Model Development

Five tree-based classification models are trained on `TrainSplit` (104,126 observations, 143 predictors) using MATLAB's **Classification Learner App**:

- **Decision Trees (Fine, Medium, Coarse):** Models that classify patients via a sequence of clinical threshold splits. Comparing Fine, Medium, and Coarse trees evaluates the trade-off between model flexibility and overfitting.
- **Bagged Trees (Ensemble):** Trains multiple decision trees on bootstrapped samples and aggregates their predictions to reduce variance compared to a single tree.
- **Boosted Trees (Ensemble):** Builds trees sequentially so each new tree focuses on correcting the classification errors of previous trees, improving performance on complex tabular clinical data.

### Step 4: Model Comparison

All five models are compared on validation accuracy, Precision, Recall, F1-score, and Confusion Matrix counts for the positive class (`diabetes_mellitus = 1`).

### Step 5: Model Evaluation

The selected model is evaluated using held-out labelled testing data (`Val_Ready.csv` / `TestLabelledSplit`) using:

- Accuracy
- Precision
- Recall (Sensitivity)
- F1-score
- Confusion Matrix

## 6. Tools and Technologies

| Tool / Technology | Purpose |
|---|---|
| MATLAB | Data preprocessing, splitting, and scripting (`cleanScript.m`) |
| Statistics and Machine Learning Toolbox | `cvpartition`, Classification Learner App, Decision Trees, and Tree Ensembles |
| MATLAB Visualization tools | Missing-value bar plots and Confusion Matrix analysis |
| CSV | Dataset storage and intermediate/ready data exports |

## 7. Project Structure

```text
Group7-Diabetes-Prediction/
│
├── README.md
├── cleanScript.m                 # Main preprocessing & leakage-free split script (RUN FIRST)
│
├── TrainingWiDS2021.csv          # Raw labelled training dataset (place in working folder)
├── UnlabeledWiDS2021.csv         # Raw unlabeled test dataset (place in working folder)
│
├── Train_Ready.csv               # 80% stratified training set (104,126 rows, 143 predictors, 0 NaNs)
├── Val_Ready.csv                 # 20% held-out labelled test set (26,031 rows, 0 NaNs)
├── Test_Ready.csv                # Cleaned unlabeled test set aligned to training medians
│
├── Train_StructuralClean.csv     # Intermediate structurally cleaned training table
├── Test_StructuralClean.csv      # Intermediate structurally cleaned test table
├── TrainClean_v1.csv             # Earlier v1 numeric-only baseline training export
└── TestClean_v1.csv              # Earlier v1 numeric-only baseline test export
