# Week 5 Homework — Rebuild with an LLM

**Time:** about 60–75 minutes.

This week you will get an LLM assistant to rebuild the unsupervised workflow
you did in class (scale the features, choose K with the elbow and silhouette
methods, fit K-Means, profile the segments, and look at the data with PCA), on
a dataset for a fictional shopping mall's loyalty program, and you will check
every stage of its work. Then you will check the segment personas it writes,
claim by claim.

## Do these in order

1. **Keep the method guide handy.** You read
   [`Rebuild_With_An_LLM_Guide.md`](../../../week1/student_materials/rebuild_with_llm/Rebuild_With_An_LLM_Guide.md)
   in Week 1. This week uses the same loop (Delegate → Run → Verify →
   Receipt) and the same receipt format. There is nothing new to read, but
   the UNTESTABLE verdict gets a real workout this week.
2. **Make your isolated folder.** Create a new, empty folder outside the
   course folder, and copy the three files from
   [`assistant_folder/`](assistant_folder/) into it. Give your assistant
   that folder only.
3. **Open [`week5_rebuild_with_llm.ipynb`](week5_rebuild_with_llm.ipynb)**
   from this course folder and work through it, Stage 0 to Stage 5.

## What's here

| File | What it is | Does the assistant see it? |
|---|---|---|
| `week5_rebuild_with_llm.ipynb` | Your workspace: prompts, checks, receipts | **No** — it contains the checks |
| `assistant_folder/linden_members.csv` | The data | Yes |
| `assistant_folder/project_brief.md` | The business case | Yes |
| `assistant_folder/data_dictionary.md` | What each column means | Yes |

## What you hand in

The notebook, with every check cell run, a receipt for every stage
(Receipts #0–#5), and your two-sentence answer at the end.

## No LLM access?

The notebook's appendix has backup assistant outputs. Use them, run your
checks exactly the same way, and note "used Appendix A#" in your receipts.
