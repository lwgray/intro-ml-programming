# Data Dictionary — `lakemont_survey.csv`

*As provided by Lakemont's data team.* One row per survey respondent who
answered the income question.

| Column | Meaning |
|---|---|
| `age` | Respondent's age, in years |
| `workclass` | Type of employer (private, self-employed, government, …) |
| `fnlwgt` | Survey sampling weight. **Not a feature** (see the brief) |
| `education` | Highest education level, as text. **Not a feature** (duplicates `education-num`) |
| `education-num` | Highest education level, as a number (higher = more education) |
| `marital-status` | Marital status |
| `occupation` | Occupation group |
| `relationship` | Respondent's role in the household (husband, wife, own child, …) |
| `race` | Race, as reported |
| `sex` | Sex, as reported |
| `capital-gain` | Capital gains reported for the year, in dollars |
| `capital-loss` | Capital losses reported for the year, in dollars |
| `hours-per-week` | Usual hours worked per week |
| `native-country` | Country of birth |
| `cohort_high_earner_pct` | Percentage of high earners in the respondent's labor-market cohort (respondents with the same occupation, education level, five-year age band, sex, and usual weekly hours). Computed by Lakemont's data team from this survey file |
| `income` | **Target.** `>50K` if the respondent reported earning more than $50K a year, otherwise `<=50K` |
