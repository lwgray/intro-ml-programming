# Week 2 Homework — Rebuild with an LLM

**Time:** about 60–75 minutes.

This week you will get an LLM assistant to rebuild the logistic regression
classifier you built in class, on data for a fictional breast clinic, and you
will check every stage of its work: the metrics, which class they are about,
and the decision threshold.

## Do these in order

1. **Keep the Week 1 method guide handy:**
   [`Rebuild_With_An_LLM_Guide.md`](../../../week1/student_materials/rebuild_with_llm/Rebuild_With_An_LLM_Guide.md).
   You read it in Week 1 (Delegate → Run → Verify → Receipt, the receipt
   format, and the three kinds of hallucination). No need to reread it.
2. **Make your isolated folder.** Create a new, empty folder outside the
   course folder, and copy the three files from
   [`assistant_folder/`](assistant_folder/) into it. Give your assistant
   that folder only.
3. **Open [`week2_rebuild_with_llm.ipynb`](week2_rebuild_with_llm.ipynb)**
   from this course folder and work through it, Stage 0 to Stage 5.

## What's here

| File | What it is | Does the assistant see it? |
|---|---|---|
| `week2_rebuild_with_llm.ipynb` | Your workspace: prompts, checks, receipts | **No** — it contains the checks |
| `assistant_folder/alder_ridge_fna.csv` | The data | Yes |
| `assistant_folder/project_brief.md` | The business case and the clinic's rule | Yes |
| `assistant_folder/data_dictionary.md` | What each column means | Yes |

## What you hand in

The notebook, with every check cell run, a receipt for every stage
(Receipts #0–#5), and your two-sentence answer at the end.

## No LLM access?

The notebook's appendix has backup assistant outputs. Use them, run your
checks exactly the same way, and note "used Appendix A#" in your receipts.
