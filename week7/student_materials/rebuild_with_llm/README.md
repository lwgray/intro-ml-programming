# Week 7 Homework — Rebuild with an LLM

**Time:** about 60–75 minutes (including two training runs of about a
minute each).

This week you will get an LLM assistant to rebuild the production-style
Fashion-MNIST pipeline you built in class (three-way split, Dropout,
EarlyStopping, one look at the test set, a saved model) for a fictional
online clothing store, and you will check every stage of its work.

## Do these in order

1. **Reopen the method guide if you need it.** You read
   [`Rebuild_With_An_LLM_Guide.md`](../../../week1/student_materials/rebuild_with_llm/Rebuild_With_An_LLM_Guide.md)
   in Week 1. The loop (Delegate → Run → Verify → Receipt), the receipt
   format, and the three kinds of hallucination are the same this week.
2. **Make your isolated folder.** Create a new, empty folder outside the
   course folder, and copy the four files from
   [`assistant_folder/`](assistant_folder/) into it. Give your assistant
   that folder only.
3. **Open [`week7_rebuild_with_llm.ipynb`](week7_rebuild_with_llm.ipynb)**
   from this course folder and work through it, Stage 0 to Stage 5.

## What's here

| File | What it is | Does the assistant see it? |
|---|---|---|
| `week7_rebuild_with_llm.ipynb` | Your workspace: prompts, checks, receipts | **No** — it contains the checks |
| `assistant_folder/atelier_catalog.npz` | Catalog photos, category tags, product IDs (training + validation) | Yes |
| `assistant_folder/atelier_new_products.npz` | New-product photos and tags (the test set) | Yes |
| `assistant_folder/project_brief.md` | The business case | Yes |
| `assistant_folder/data_dictionary.md` | What each file and array contains | Yes |

## What you hand in

The notebook, with every check cell run, a receipt for every stage
(Receipts #0–#5), and your two-sentence answer at the end.

## No LLM access?

The notebook's appendix has backup assistant outputs. Use them, run your
checks exactly the same way, and note "used Appendix A#" in your receipts.
