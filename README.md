# Socioeconomic Factors and Serious Psychological Distress

An exploratory health data science project using the 2024 California Health Interview Survey (CHIS) Adult Public Use File. This personal portfolio project combines Python, Pandas, SQLite, data visualization, and scikit-learn to characterize associations and compare classification models.

## Research question

How do age group, educational attainment and federal poverty level relate to past-month serious psychological distress (SPD) among respondents, and how well can three demographic/socioeconomic features distinguish SPD-positive from SPD-negative records?

## Data and methods

- Original dataset: 24,810 adult respondents, 897 variables.
- Analytic sample: 24,794 records after exclusion of 16 proxy-skipped target records; no further feature exclusions.
- Target: Kessler K6 score ≥ 13 (binary SPD indicator), cross-checked against the official `DSTRS30` indicator.
- Features: poverty level (`POVLL`), educational attainment (`SREDUC`), and recoded age group (`SRAGE_P1`).
- Data validation: documented category checks, Pandas/SQL agreement, and target validation.
- Modeling: stratified 80/20 split, one-hot encoding within pipelines, majority-class baseline, balanced logistic regression, and balanced random forest.
- Evaluation: accuracy, precision, recall, F1, ROC-AUC, average precision, and confusion matrices.

## Results

The unweighted analytic sample contained 1,368 SPD-positive records (5.52%). The observed proportion was 11.19% for respondents at 0–99% of the federal poverty level, compared with 3.58% for respondents at 300% or above.

![Group proportions](outputs/group_proportions.png)

### Held-out test performance

| Model | Accuracy | Precision | Recall | F1 | ROC-AUC | Average precision |
|---|---:|---:|---:|---:|---:|---:|
| Baseline | 0.9447 | 0.0000 | 0.0000 | 0.0000 | 0.5000 | 0.0553 |
| Logistic Regression | 0.6963 | 0.1096 | 0.6314 | 0.1868 | 0.7109 | 0.1099 |
| Random Forest | 0.7007 | 0.1056 | 0.5912 | 0.1792 | 0.6854 | 0.1003 |

Logistic regression had greater ROC-AUC and average precision than the random forest on this split. The high-accuracy majority-class baseline detected no positive cases. Logistic regression recovered 63.1% of positive observations, but its precision of 11.0% demonstrates the substantial false-positive burden.

![ROC and precision-recall curves](outputs/model_curves.png)

![Confusion matrices](outputs/confusion_matrices.png)

## Reproduce the analysis

1. Obtain the CHIS 2024 Adult SAS file through the official UCLA CHIS public-use portal, accepting the applicable terms.
2. Extract and place `adult_2024.sas7bdat` in the `data/` directory.
3. Use Python 3 and install the environment:

   ```bash
   python -m pip install -r requirements.txt
   jupyter notebook
   ```

4. Open `CHIS_Mental_Health_Analysis.ipynb` and run all cells. In Colab, upload the SAS file into `/content/` before running.
5. The notebook generates the aggregate CSV tables and figures in `outputs/`. The SQL query is also provided in `sql/poverty_spd.sql`.

The raw microdata are not distributed in this repository. Only aggregate outputs and code are included.

## Limitations and responsible use

This is a cross-sectional, unweighted analysis of a survey sample, not a statewide prevalence estimate or causal analysis. It does not model future onset, apply survey weights or estimate design-based uncertainty. The models have limited predictors, low precision, no calibration assessment, and no external or subgroup validation. They are **not intended for clinical decisions, screening or deployment**. The results reflect one held-out test split, not a guarantee of future performance.

## Source

California Health Interview Survey. *CHIS 2024 Adult Survey Public Use File Data Dictionary.* UCLA Center for Health Policy Research, October 2025. Relevant pages: A-1, F-4, G-11, K-24.

[UCLA CHIS One-Year Public Use Files](https://healthpolicy.ucla.edu/our-work/public-use-files/one-year-public-use-files-pufs?language=en)

## Reproducibility verification

The author ran the original exploratory notebook. The cleaned portfolio version was re-executed against the original data, with checks for documented variable coding, target agreement and consistent aggregate results.

## Development note

AI tools were used during project development.
