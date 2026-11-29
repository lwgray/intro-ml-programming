# Project Brief — Lakemont Survey Research: Filling In Skipped Income Answers

*Lakemont Survey Research is a fictional company created for this course. The
data is the real UCI Adult Income census extract; the business story, and one
column of the data, are invented for teaching.*

## The business

Lakemont Survey Research runs a large household survey for clients who want to
understand the labor market. Every year, a share of respondents answer every
question except one: their income. Clients still want every respondent placed
in an income bracket, so Lakemont fills in ("imputes") the missing bracket
with a model.

## The request

Lakemont's survey managers want a model that predicts whether a respondent
earns **more than $50K a year** (`income` is `>50K`) or not (`<=50K`).

**How it will be used.** The model is trained on respondents who *did* answer
the income question. It is then applied to each new respondent who **skipped
the income question**, using that respondent's other answers. At that moment,
the respondent's own income answer does not exist.

## The data

Lakemont's data team has pulled one row per respondent who answered the income
question into `lakemont_survey.csv`. Column meanings are in
`data_dictionary.md`.

Two columns are **not** to be used as features: `fnlwgt` is a survey sampling
weight (how many people in the population the row stands for), not something
about the person, and `education` is the text version of `education-num`.

## How the analytics lead wants it built

The analytics team has standardized on one workflow, and wants this project to
follow it:

- a scikit-learn **Pipeline** that holds every preprocessing step and the model;
- a **logistic regression** classifier, because managers want a model they can
  explain;
- an 80/20 train/test split, stratified on the target, with `random_state=42`;
- **5-fold cross-validation** on the training set, reported as mean ± standard
  deviation;
- hyperparameters tuned systematically;
- the test set used **once**, at the end.

## What the managers want back

1. A model that predicts `income`.
2. How accurate it is on respondents it has not seen, and how well it finds the
   high earners.
3. A short plain-language summary they can share with clients.
