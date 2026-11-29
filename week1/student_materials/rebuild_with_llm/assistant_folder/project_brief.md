# Project Brief — Bayline Realty: Neighborhood Value Estimates

*Bayline Realty is a fictional brokerage created for this course. The data is
built from real California census data; the business story, and parts of the
data, are invented for teaching.*

## The business

Bayline Realty is a residential real estate brokerage operating across
California. Its agents help homeowners decide what price to list their homes
at. Agents need a fast, consistent first estimate of what homes in a
neighborhood are worth, which they then refine with a site visit.

## The request

Bayline's sales managers want a model that estimates the **median home value
of each census block group** (a neighborhood of roughly 600–3,000 people).

**How it will be used.** Each January, at the start of the selling season,
the model will produce an estimate for every block group. Agents use those
estimates all year as a starting point for listing conversations. The model
is trained on last year's records, then applied to the new year — at a moment
when none of the new year's home sales have happened yet.

## The data

Bayline's data team has pulled one row per block group into
`bayline_homes.csv`. Column meanings are in `data_dictionary.md`.

## What the managers want back

1. A model that predicts `median_house_value`.
2. How accurate it is, in dollars, on block groups it has not seen.
3. A short plain-language summary they can share with agents.

The managers have asked for a **linear regression** to start with, because
they want to be able to explain each feature's effect to agents.
