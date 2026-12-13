
# Dataset Source

This project uses the **WiDS Datathon 2021** dataset for the diabetes mellitus prediction task.

## Download

The original dataset is available on Kaggle:

[WiDS Datathon 2021 – Dataset](https://www.kaggle.com/competitions/widsdatathon2021/data)

## Dataset Description

The WiDS Datathon 2021 challenge focuses on predicting whether an ICU patient has been diagnosed with diabetes mellitus, using patient and clinical information.

## Data Preparation

For this project, the labelled dataset was prepared and divided into:

- **Training set (`TrainSplit`)**: 104,126 observations (80%)
- **Testing set (`TestLabelledSplit`)**: 26,031 observations (20%)

The training set is used to train and compare classification models with 5-fold cross-validation. The testing set is kept separate and reserved for the final evaluation of the selected model.

## Target Variable

- `diabetes_mellitus` — indicates whether the patient has diabetes mellitus.

## Notes

- The dataset is hosted on Kaggle. A Kaggle account and acceptance of the competition rules may be required to access the files.
- The train/test split and any preprocessing used in this project should be documented separately so the results can be reproduced.
