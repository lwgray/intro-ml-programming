# Project Brief — Alder Ridge Breast Clinic: A Second Reader for Biopsy Results

*Alder Ridge Breast Clinic is a fictional clinic created for this course. The
data is the real Breast Cancer Wisconsin (Diagnostic) dataset; the clinic, its
workflow and its rule are invented for teaching. This is a learning exercise,
not medical advice.*

## The business

Alder Ridge is an outpatient breast clinic. When a patient has a breast lump,
the clinic takes a **fine-needle aspirate** (FNA): a thin needle draws a few
cells from the lump, the cells are photographed under a microscope, and image
software measures each cell nucleus (its size, shape and texture). Those
measurements are the columns in our data.

A pathologist then reads every case. If the case looks possibly malignant
(cancerous), the patient is sent for a **surgical biopsy**, which gives a
definite answer.

## The request

The clinic wants a model that acts as a **second reader**: for each new FNA,
it predicts whether the tumor is malignant or benign, so that cases the model
flags as possibly malignant always get a second look and, if needed, a
surgical biopsy.

**Which error is worse.** The clinic's medical director put it this way:

- If the model calls a **malignant** tumor benign, a cancer can go untreated
  for months. This is the error the clinic most wants to avoid.
- If the model calls a **benign** tumor possibly malignant, the patient has an
  unnecessary biopsy: a minor procedure, some days of worry, and a cost. Bad,
  but recoverable.

**The clinic's rule.** On tumors the model has not seen, it must **catch at
least 97% of the malignant tumors.** Among the settings that meet that rule,
the clinic prefers the one that sends the **fewest benign tumors** to
unnecessary biopsy.

## The data

The clinic's data team has pulled one row per tumor into `alder_ridge_fna.csv`.
Each row is one patient's FNA measurements plus the final diagnosis, which was
confirmed later by biopsy or follow-up. Column meanings are in
`data_dictionary.md`.

## What the clinic wants back

1. A **logistic regression** model (the director wants something whose
   behavior can be explained to the pathologists).
2. How well it performs on tumors it has not seen, and whether it meets the
   clinic's rule.
3. A recommended **decision threshold**, with the trade-off in plain numbers:
   how many malignant tumors it misses, and how many benign tumors it sends to
   biopsy.
4. A short plain-language summary the director can share with the
   pathologists.
