# Week 1 Homework — Rebuild with an LLM

**Time:** about 20 minutes of reading + 60–75 minutes of work.

This week you will get an LLM assistant to rebuild the linear regression
pipeline you built in class, on a dataset for a fictional real estate
brokerage, and you will check every stage of its work.

## Do these in order

1. **Read [`Rebuild_With_An_LLM_Guide.md`](Rebuild_With_An_LLM_Guide.md).**
   It explains the method you'll use every week for the rest of the course
   (Delegate → Run → Verify → Receipt) and what LLM hallucinations are. You
   only need to read it once; later weeks point back to it.
2. **Make your isolated folder.** Create a new, empty folder outside the
   course folder, and copy the three files from
   [`assistant_folder/`](assistant_folder/) into it. Give your assistant
   that folder only. (The guide explains why.)
3. **Open [`week1_rebuild_with_llm.ipynb`](week1_rebuild_with_llm.ipynb)**
   from this course folder and work through it, Stage 0 to Stage 5.

## What's here

| File | What it is | Does the assistant see it? |
|---|---|---|
| `Rebuild_With_An_LLM_Guide.md` | The method, receipts, and hallucinations | No |
| `week1_rebuild_with_llm.ipynb` | Your workspace: prompts, checks, receipts | **No** — it contains the checks |
| `assistant_folder/bayline_homes.csv` | The data | Yes |
| `assistant_folder/project_brief.md` | The business case | Yes |
| `assistant_folder/data_dictionary.md` | What each column means | Yes |

## What you hand in

The notebook, with every check cell run, a receipt for every stage
(Receipts #0–#5), and your two-sentence answer at the end.

## No LLM access?

The notebook's appendix has backup assistant outputs. Use them, run your
checks exactly the same way, and note "used Appendix A#" in your receipts.
