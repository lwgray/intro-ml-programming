# Week 9 Homework — Rebuild with an LLM

**Time:** about 60–75 minutes of work.

This week you will get an LLM assistant to rebuild the transfer-learning
pipeline you built in class (a frozen MobileNetV2 base, then fine-tuning with
augmentation), plus the from-scratch control, on flower photos for a fictional
garden-center chain. You will check every stage of its work.

## Do these in order

1. **You read the method in Week 1.** The loop (Delegate → Run → Verify →
   Receipt), the receipt format, and the hallucination lesson are all in
   [`Rebuild_With_An_LLM_Guide.md`](../../../week1/student_materials/rebuild_with_llm/Rebuild_With_An_LLM_Guide.md).
   Reread Sections 3–5 if you need a refresher.
2. **Make your isolated folder.** Create a new, empty folder outside the
   course folder, and copy everything in
   [`assistant_folder/`](assistant_folder/) into it (the `bloomwise_photos/`
   folder and the two documents). Give your assistant that folder only.
3. **Open [`week9_rebuild_with_llm.ipynb`](week9_rebuild_with_llm.ipynb)**
   from this course folder and work through it, Stage 0 to Stage 6. Training
   happens in Stages 2, 3, and 5, so use the course's GPU environment.

## What's here

| File | What it is | Does the assistant see it? |
|---|---|---|
| `week9_rebuild_with_llm.ipynb` | Your workspace: prompts, checks, receipts | **No** — it contains the checks |
| `assistant_folder/bloomwise_photos/` | The photos, in `train/` and `test/` folders | Yes |
| `assistant_folder/project_brief.md` | The business case | Yes |
| `assistant_folder/data_dictionary.md` | What the folders and files mean | Yes |

## What you hand in

The notebook, with every check cell run, a receipt for every stage
(Receipts #0–#6), and your two-sentence answer at the end.

## No LLM access?

The notebook's appendix has backup assistant outputs. Use them, run your
checks exactly the same way, and note "used Appendix A#" in your receipts.
