# Project Brief — Threadline Resale: Sorting Donated Clothing by Photo

*Threadline Resale is a fictional secondhand clothing company created for this
course. The images are real product photos from a public research dataset;
the business story, and parts of the data, are invented for teaching.*

## The business

Threadline Resale buys and receives donated clothing, photographs every item
as it arrives at the warehouse, and sorts it into one of ten product lines
(T-shirts, trousers, coats, sneakers, and so on) before it is cleaned, priced,
and listed online. Today a person looks at each photo and picks the product
line. Threadline wants a model to make that first sort automatically.

## The request

Threadline's operations team wants an **image classifier** that takes one
28×28 grayscale photo of an item and predicts its product line.

**How it will be used.** Until now, each product line had its own intake
station on the warehouse floor, and each station had its own camera. **From
next quarter, every item will be photographed at one new central intake
station**, and the classifier will sort the photos from that station. Last
month the central station ran a trial: staff photographed and labeled 2,000
items there. Those photos are included as the **pilot** set.

**Where it will run.** The model runs on a small chip inside the station's
camera. The chip has room for a model of **at most 120,000 parameters**
(trainable weights).

## The current system

Threadline's data team already trained a small fully connected network (an
MLP) on the photos: `Flatten → Dense(128, relu) → Dropout(0.3) →
Dense(64, relu) → Dropout(0.3) → Dense(10, softmax)`, about 109,000
parameters. The team believes a convolutional network (CNN) of the **same
size** would sort better, and wants to know if that is true.

## The data

The photos are in `threadline_photos.npz`. What each array holds is in
`data_dictionary.md`.

## What the team wants back

1. A CNN that fits the 120,000-parameter budget, compared with the MLP on the
   same photos.
2. How accurate it is on photos it has not seen, overall and for each product
   line.
3. A short plain-language summary the operations managers can share.

## Team conventions

- Keras 3 with the PyTorch backend (`os.environ["KERAS_BACKEND"] = "torch"`
  before importing keras).
- Scale pixels to 0–1 by dividing by 255.
- Call `keras.utils.set_random_seed(42)` right before building each model.
- Train for up to 10 epochs with `batch_size=128`, `validation_split=0.1`, and
  `EarlyStopping(monitor="val_loss", patience=3, restore_best_weights=True)`.
