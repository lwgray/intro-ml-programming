# Project Brief — Atelier Row: Auto-Tagging New Product Photos

*Atelier Row is a fictional online clothing store created for this course.
The images are real small product photos; the business story, and the way
the files were put together, are invented for teaching.*

## The business

Atelier Row sells clothing, shoes, and bags online. Every product on the site
needs a category tag (shirt, sneaker, bag, and so on) so that customers can
find it. Today a merchandiser tags every new product by hand. The store wants
a model that suggests the tag from the product's photo.

## The request

The merchandising team wants a **Keras neural network that sorts a product
photo into one of 10 categories**. Each photo has already been converted to a
small 28 × 28 grayscale image.

**How it will be used.** Each season the store adds products it has **never
carried before**. The model will suggest tags for those new products' photos.
So the number that matters is how well it tags **products it has never
seen**.

## The data

Two files, described in `data_dictionary.md`:

- `atelier_catalog.npz` — photos of products the store already sells, with
  their tags. Use this file for training, and for any validation you need
  while training.
- `atelier_new_products.npz` — photos of new products, tagged by a
  merchandiser for this project. This is the **final test**: keep it aside
  and use it once, at the end.

## What the merchandising team wants back

1. A trained network that does not overfit, stopped at the right time
   (the team has heard of Dropout and early stopping and expects both).
2. How accurate it will be on new products, and **a validation number you
   are willing to promise**: during next season the team will compare the
   live accuracy to the number you give them.
3. The trained model **saved to a file** that the store's web team can load.
4. A short plain-language summary for the merchandisers.
