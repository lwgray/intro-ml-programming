# Project Brief — Bloomwise: Flower ID for a Garden-Center App

*Bloomwise is a fictional garden-center chain created for this course. The
photos are real flower photos from a public research dataset; the business
story, and parts of the data, are invented for teaching.*

## The business

Bloomwise runs garden centers and a phone app. Customers photograph a flower
in their own garden, and the app tells them which of the five flowers
Bloomwise specializes in it is (foxglove, passion flower, petunia, rose, water
lily), then links to care guides and plants in stock.

## The request

Bloomwise wants an **image classifier** that takes one customer photo and
predicts which of the five flowers it shows.

**How it will be used.** The model will classify **new photos taken by
customers**, of plants it has never seen before.

## The disagreement

Bloomwise has only about 500 labeled photos. Two people on the team disagree
about how to build the model:

- **The ML engineer** wants to train MobileNetV2 **from scratch** (random
  starting weights) on Bloomwise's own photos. In a first trial, it "scored
  very well on our test folder," and it would not depend on anyone else's
  pretrained weights.
- **The product lead** wants **transfer learning**: start from MobileNetV2
  pretrained on ImageNet, train a new head on the frozen base, then fine-tune.

Bloomwise wants both approaches built the same way and compared honestly, so
it can decide.

## The data

The photos are in `bloomwise_photos/`, already split into `train/` and
`test/` folders with one subfolder per flower. Details are in
`data_dictionary.md`.

## What the team wants back

1. A from-scratch model and a transfer-learning model, compared on photos
   they were not trained on.
2. Whether fine-tuning the transfer model helps.
3. A short plain-language recommendation the managers can act on.

## Team conventions

- Keras 3 with the PyTorch backend (`os.environ["KERAS_BACKEND"] = "torch"`
  before importing keras).
- Load every photo with PIL, convert to RGB, resize to 160×160, and keep the
  pixel values as float32 in 0–255. Class index = alphabetical order of the
  folder names.
- MobileNetV2 at `input_shape=(160, 160, 3)`, `include_top=False`, with a
  `GlobalAveragePooling2D → Dropout(0.3) → Dense(5, softmax)` head.
- Call `keras.utils.set_random_seed(42)` right before building each model.
- `batch_size=32`. No validation split (there are too few photos); score on
  the test folder only after training.
