# Data Dictionary — `atelier_catalog.npz` and `atelier_new_products.npz`

*As provided by Atelier Row's data team.* Both files are NumPy `.npz`
archives. Open one with `data = np.load("atelier_catalog.npz")`; then
`data["images"]`, `data["labels"]` and `data["product_id"]` are the three
arrays inside.

## What is in each file

| Array | Shape | Meaning |
|---|---|---|
| `images` | (number of photos, 28, 28) | One product photo per image, 28 × 28 pixels, grayscale. Each pixel is a whole number from **0 (black background) to 255 (brightest)** |
| `labels` | (number of photos,) | The category tag, a whole number 0–9 (table below) |
| `product_id` | (number of photos,) | The store's catalog number for the product in the photo. Some products were photographed more than once, so the same `product_id` can appear on more than one photo |

## Category tags

| Label | Category | Label | Category |
|---|---|---|---|
| 0 | T-shirt/top | 5 | Sandal |
| 1 | Trouser | 6 | Shirt |
| 2 | Pullover | 7 | Sneaker |
| 3 | Dress | 8 | Bag |
| 4 | Coat | 9 | Ankle boot |

## Where the photos came from

| File | Source |
|---|---|
| `atelier_catalog.npz` | The store's current catalog: products it already sells, tagged by merchandisers |
| `atelier_new_products.npz` | New products being added next season, tagged by a merchandiser for this project. None of these products is in the catalog file |

The photos in each file are in no particular order.
