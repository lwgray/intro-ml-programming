# Project Brief — Kestrel Bank: Pre-Qualifying Applicants for Premier Planning

*Kestrel Bank is a fictional bank created for this course. The data is built
from the real Adult Income data (1994 US Census survey records); the bank, its
product and parts of the data are invented for teaching.*

## The business

Kestrel Bank offers **Premier Planning**, a financial-planning service for
customers who earn more than $50,000 a year. Applicants who qualify get a call
from a planner within a day; applicants who don't are offered the bank's
standard online tools instead. Planners' time is expensive, so the bank wants
to route applicants well.

## The request

The bank's product managers want a model that predicts whether an applicant
**earns more than $50,000 a year**.

**How it will be used.** When a person submits the Premier Planning online
application form, the model scores them **at that moment**, using only what
they entered on the form: their age, years of education, capital gains and
capital losses last year, and usual hours worked per week. The model's answer
decides whether a planner calls.

## The data

The bank's data team built `kestrel_applicants.csv` by combining two customer
exports into one file and numbering the records. One row per person; the
income answer comes from a later verification. Column meanings are in
`data_dictionary.md`.

## What the managers want back

The managers have heard about three tree-based models and want a fair
comparison before they pick one:

1. A **Decision Tree**, a **Random Forest**, and **XGBoost**, compared in one
   table on the same test set.
2. Which applicant details the models rely on most (**feature importance**),
   in plain language.
3. A check that the chosen model is not just memorizing its training data.
4. A short plain-language summary with a recommendation.
