# Week 10 Homework — Rebuild with an LLM

**Time:** about 60–75 minutes of work, plus the time your fine-tunes take to
train (you will train two models, each about as long as the one in class).

This week you will get an LLM assistant to rebuild the DistilBERT fine-tune
you built in class, for a fictional media-monitoring company that routes news
stories to analyst desks, and you will check every stage of its work.

You read the method in Week 1:
[`Rebuild_With_An_LLM_Guide.md`](../../../week1/student_materials/rebuild_with_llm/Rebuild_With_An_LLM_Guide.md)
(Delegate → Run → Verify → Receipt, the receipt format, and the three kinds
of hallucination). Keep it open; it is not repeated here.

## Do these in order

1. **Make your isolated folder.** Create a new, empty folder outside the
   course folder, and copy the four files from
   [`assistant_folder/`](assistant_folder/) into it. Give your assistant
   that folder only.
2. **Open [`week10_rebuild_with_llm.ipynb`](week10_rebuild_with_llm.ipynb)**
   from this course folder, on the same machine where you ran the in-class
   notebook (it needs a GPU to train quickly), and work through it, Stage 0
   to Stage 5.

## What's here

| File | What it is | Does the assistant see it? |
|---|---|---|
| `week10_rebuild_with_llm.ipynb` | Your workspace: prompts, checks, receipts | **No** — it contains the checks |
| `assistant_folder/routed_stories_train.csv` | 2,000 training stories | Yes |
| `assistant_folder/routed_stories_holdout.csv` | 500 holdout stories | Yes |
| `assistant_folder/project_brief.md` | The business case | Yes |
| `assistant_folder/data_dictionary.md` | What each column means | Yes |

## What you hand in

The notebook, with every check cell run, a receipt for every stage
(Receipts #0–#5), and your two-sentence answer at the end.

## No LLM access?

The notebook's appendix has backup assistant outputs. Use them, run your
checks exactly the same way, and note "used Appendix A#" in your receipts.
