# Data Dictionary — `kestrel_train.npz` and `kestrel_test.npz`

*As provided by Kestrel Freight's data team.* Both files are NumPy `.npz`
archives. Open one with `data = np.load("kestrel_train.npz")`; then
`data["images"]` and `data["labels"]` are the two arrays inside.

## What is in each file

| Array | Shape | Meaning |
|---|---|---|
| `images` | (number of images, 28, 28) | One digit box per image, 28 × 28 pixels, grayscale. Each pixel is a whole number from **0 (no ink) to 255 (darkest ink)** |
| `labels` | (number of images,) | The digit a clerk typed for that box, 0–9 |

## Where the images came from

| File | Source |
|---|---|
| `kestrel_train.npz` | **The scanning archive**: digit boxes from past years' slips, each checked by a clerk |
| `kestrel_test.npz` | Assembled by the data team for this project: the **2024 quality-audit sample** (boxes from slips written by recently hired drivers, each checked by two clerks), plus **additional boxes pulled from the scanning archive** to make the evaluation set larger |

The images in each file are in no particular order.
