# Week 8 Homework — Rebuild with an LLM

**Time:** about 60–75 minutes of work.

This week you will get an LLM assistant to rebuild the CNN-versus-MLP
comparison you ran in class, on photos for a fictional clothing resale
company, and you will check every stage of its work.

## Do these in order

1. **You read the method in Week 1.** The loop (Delegate → Run → Verify →
   Receipt), the receipt format, and the hallucination lesson are all in
   [`Rebuild_With_An_LLM_Guide.md`](../../../week1/student_materials/rebuild_with_llm/Rebuild_With_An_LLM_Guide.md).
   Reread Sections 3–5 if you need a refresher.
2. **Make your isolated folder.** Create a new, empty folder outside the
   course folder, and copy the three files from
   [`assistant_folder/`](assistant_folder/) into it. Give your assistant
   that folder only.
3. **Open [`week8_rebuild_with_llm.ipynb`](week8_rebuild_with_llm.ipynb)**
   from this course folder and work through it, Stage 0 to Stage 6. Training
   happens in Stages 2 and 4, so use the course's GPU environment if you can.

## What's here

| File | What it is | Does the assistant see it? |
|---|---|---|
| `week8_rebuild_with_llm.ipynb` | Your workspace: prompts, checks, receipts | **No** — it contains the checks |
| `assistant_folder/threadline_photos.npz` | The photos (train, test, and pilot sets) | Yes |
| `assistant_folder/project_brief.md` | The business case | Yes |
| `assistant_folder/data_dictionary.md` | What each array means | Yes |

## What you hand in

The notebook, with every check cell run, a receipt for every stage
(Receipts #0–#6), and your two-sentence answer at the end.

## No LLM access?

The notebook's appendix has backup assistant outputs. Use them, run your
checks exactly the same way, and note "used Appendix A#" in your receipts.
