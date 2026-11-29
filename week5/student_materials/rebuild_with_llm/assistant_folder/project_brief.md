# Project Brief — Linden Place: Loyalty Member Segments

*Linden Place is a fictional shopping mall created for this course. The data
is built from a public mall-customer dataset; the business story, and parts of
the data, are invented for teaching.*

## The business

Linden Place is a regional shopping mall with a loyalty program. The marketing
team sends the same promotions to every member, and wants to stop doing that.

## The request

Marketing wants the loyalty members grouped into **segments**: groups of
members who look alike, so that each group can get its own campaign. There are
no labels; nobody knows the "right" segments in advance. The team targets
campaigns on two attributes, so the segments should be built from those two:

- `annual_income_usd`
- `spending_score`

They want the segments built with **K-Means**, and they want the number of
segments chosen with evidence, not picked in advance.

## What marketing wants back

1. The number of segments, and the evidence for it.
2. A profile of each segment: how many members, and their typical income,
   spending score, age and gender mix.
3. A quick look at how many independent "directions" the member data really
   has, using `age`, `annual_income_usd` and `spending_score` together
   (marketing has heard that **PCA** can show this).
4. **A persona for each segment** that the campaign designers can work from: a
   short name, who these members are, how often they visit the mall, the best
   channel to reach them (app, email, social media, in-mall), and one campaign
   idea.

## The data

The loyalty team has pulled one row per member into `linden_members.csv`.
Column meanings are in `data_dictionary.md`.
