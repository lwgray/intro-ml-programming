# Project Brief — Wirefold: Routing Wire Stories to the Right Desk

*Wirefold is a fictional media-monitoring company created for this course. The
stories are real news items from a public dataset; the business story, and
parts of the data, are invented for teaching.*

## The business

Wirefold watches the news for its clients. Stories arrive all day from the
news wire services, and each one goes to one of four analyst desks:
**World**, **Sports**, **Business**, or **Sci/Tech**. Each desk reads its
stories and writes short briefings for clients.

Today a person called a *router* reads every incoming story and sends it to a
desk. When news is busy, stories wait in a backlog before anyone routes them,
and the desks fall behind.

## The request

Wirefold's operations team wants a model that predicts the right **desk** for
a story from its text.

**How it will be used.** The model will read each story **the moment it
arrives from the wire, before any router has seen it**, and send it straight
to that desk's queue. Routers will then only double-check the stories the
model is unsure about.

## The data

Wirefold's data team exported 2,500 routed stories from last year's routing
archive:

- `routed_stories_train.csv` — 2,000 stories for training
- `routed_stories_holdout.csv` — 500 stories set aside for testing; the model
  must not learn from these

Column meanings are in `data_dictionary.md`.

## What the operations team wants back

1. A model that predicts `desk` from the story text.
2. How accurate it is on the holdout stories.
3. A short plain-language summary for the desk managers, including how well
   it works for each desk.

The data team has asked for a fine-tuned **`distilbert-base-uncased`** (a
small pretrained transformer language model), because it is fast enough to
route stories as they arrive.
