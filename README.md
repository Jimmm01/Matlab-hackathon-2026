# PREDICTING DIABETES MELLITUS WITH MATLAB

**MathWorks Workshop & Hackathon 2026**  
**Group 7**

---

## 1. Project Overview

Diabetes Mellitus is a chronic health condition that affects how the body regulates blood glucose levels. Early identification of individuals who may be at risk is important because it can support timely medical assessment and appropriate healthcare intervention.

This project focuses on developing a machine learning-based prediction model using MATLAB to predict diabetes status from clinical data.

By applying data preprocessing, machine learning algorithms and model evaluation techniques, the project aims to identify a suitable predictive model and assess its performance on unseen data.

The project is developed as part of the **MathWorks Workshop & Hackathon 2026**.

## 2. Project Objectives

The main objectives of this project are to:

- Explore and understand the provided clinical dataset.
- Identify and handle missing or unsuitable data.
- Prepare the dataset for machine learning.
- Develop and compare multiple classification models using MATLAB.
- Evaluate model performance using appropriate classification metrics.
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

The project uses the clinical dataset provided for the hackathon.

### Dataset Information

| Description | Details |
|---|---|
| Training dataset | `exampleTrain.csv` |
| Number of records | 130,157 |
| Number of input features | 180 |
| Target variable | `OutputVar` |
| Target classes | 0 and 1 |
| Missing values | Present in selected features |

The target variable, `OutputVar`, represents the classification label that the machine learning models are trained to predict. The exact interpretation of classes 0 and 1 should follow the dataset documentation.

### Data Preprocessing

The preprocessing stage includes:

1. Inspecting the dataset structure and variable types.
2. Identifying missing values.
3. Investigating columns with a high percentage of missing values.
4. Handling missing and unsuitable values using an appropriate strategy.
5. Separating input features from the target variable.
6. Splitting the data into training and testing sets.

The preprocessing decisions will be documented based on the characteristics of the dataset.

## 5. Methodology

The project follows a machine learning classification workflow.

### Step 1: Data Exploration

The dataset is examined to understand its dimensions, feature distribution, target classes and missing-value patterns.

### Step 2: Data Preprocessing

The data is cleaned and prepared to ensure that it is suitable for model training and evaluation.

### Step 3: Model Development

Multiple machine learning classification algorithms are implemented using MATLAB.

**Models evaluated:**
- **Logistic Regression:** a linear model that estimates the probability that
  a patient has diabetes mellitus. It is simple, fast and easy to interpret.
- **Decision Tree:** a model that classifies patients by following a series of
  yes/no splits on clinical variables. It is easy to visualise and explain.
  Different tree sizes (Fine, Medium, Coarse) are compared to control overfitting.
- **Bagged Trees (Random Forest-style ensemble):** an ensemble that trains many
  decision trees on resampled data and combines their votes. It is generally
  more stable than a single tree. MATLAB's Bagged Trees is similar to, but not
  identical to, every Random Forest implementation.

### Step 4: Model Comparison

The models are compared using their classification performance to identify the most suitable approach.

### Step 5: Model Evaluation

The selected model is evaluated using held-out testing data.

The evaluation includes:

- Accuracy
- Precision
- Recall (Sensitivity)
- F1-score
- Confusion Matrix

## 6. Tools and Technologies

| Tool / Technology | Purpose |
|---|---|
| MATLAB | Data processing and model development |
| MATLAB Machine Learning functions | Classification model training |
| MATLAB Visualization tools | Performance analysis and visualization |
| CSV | Dataset storage and input |

## 7. Project Structure

The project files are organised as follows:

```text
Group7-Diabetes-Prediction/
│
├── README.md
│
├── dataset/
│   └── exampleTrain.csv
│
├── code/
│   ├── main.m
│   ├── preprocessing.m
│   ├── model_training.m
│   └── model_evaluation.m
│
├── results/
│   ├── confusion_matrix.png
│   └── model_comparison.png
│
└── presentation/
    └── Group7_Presentation.pdf
```

*Note: The structure above is a suggested organisation. Update the filenames and folders to match the actual submitted files.*

## 8. How to Run the Project

1. Download or clone this repository.
2. Open MATLAB.
3. Extract the project files if they are provided in a ZIP archive.
4. Set the project folder as the MATLAB Current Folder.
5. Ensure that the dataset is located in the correct directory.
6. Open the main MATLAB script.
7. Run the script to execute the data preprocessing, model training and evaluation processes.

**Requirements:**
- MATLAB
- The dataset supplied for the hackathon
- Any additional MATLAB toolboxes required by the selected algorithms

## 9. Results and Performance

The classification models are compared to determine which model provides the most suitable performance.

| Model | Accuracy | Precision | Recall | F1-score |
|---|---|---|---|---|
| Model 1 | To be updated | To be updated | To be updated | To be updated |
| Model 2 | To be updated | To be updated | To be updated | To be updated |
| Model 3 | To be updated | To be updated | To be updated | To be updated |

**Selected Model:** To be updated.

**Reason for Selection:** To be updated based on the evaluation results.

## 10. Limitations and Future Improvements

### Limitations

- Missing values in the clinical dataset may affect model performance.
- Model performance depends on the quality and representativeness of the available data.
- Predictions may not generalise to different patient populations or healthcare settings.
- The model has not been established as a clinically validated diagnostic system.

### Future Improvements

- Explore more advanced machine learning algorithms.
- Improve missing-value handling and feature selection.
- Perform hyperparameter tuning.
- Evaluate the model using additional clinical datasets.
- Further investigate model interpretability.

## 11. Disclaimer

This project is developed for educational and hackathon purposes only. The prediction model is an experimental machine learning system and is not intended to replace professional medical advice, clinical assessment or medical diagnosis.

## 12. Acknowledgement

We would like to express our appreciation to the organisers of the **MathWorks Workshop & Hackathon 2026** for providing the opportunity to explore MATLAB and apply machine learning techniques to a healthcare-related problem.

---

**Developed by Group 7**  
*Predicting Diabetes Mellitus with MATLAB*  
*MathWorks Workshop & Hackathon 2026*
