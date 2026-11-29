# Project Brief — Kestrel Freight: Reading Handwritten Digits on Delivery Slips

*Kestrel Freight is a fictional trucking company created for this course. The
images are real handwritten digits; the business story, and the way the files
were put together, are invented for teaching.*

## The business

Kestrel Freight's drivers fill in paper delivery slips by hand. Each slip has
small boxes for numbers (dock number, pallet count, and so on), one digit per
box. Every night the slips are scanned, and clerks type the digits into the
billing system. Kestrel wants software to read the digits so that clerks only
have to look at the ones it gets wrong or is unsure about.

## The request

The operations team wants a **neural network that reads one handwritten digit
(0–9) from one box**. Each box has already been cut out of the scan, centered,
and shrunk to a 28 × 28 grayscale image.

**How it will be used.** The reader will run on slips written by **drivers
Kestrel hires from now on**: people whose handwriting has never been seen by
the model. So the number that matters is how well it reads handwriting it has
**never seen before**.

## The data

Kestrel's data team has prepared two files. Their contents are described in
`data_dictionary.md`.

- `kestrel_train.npz` — for training the network.
- `kestrel_test.npz` — for measuring how well the trained network reads.

## What the operations team wants back

1. A trained network that reads one digit per image.
2. How accurate it is on handwriting it has never seen, stated two ways: as an
   accuracy, and as **misread digits per 10,000** (each misread digit is a
   billing error a clerk has to catch).
3. A short plain-language summary they can share with the clerks' supervisors.

The team has asked for a **plain fully connected (Dense) Keras network** to
start with, the same kind the company's data team already knows how to
maintain.
