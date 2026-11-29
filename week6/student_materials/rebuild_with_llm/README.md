# Week 6 Homework — Rebuild with an LLM

**Time:** about 60–75 minutes (including two training runs of about two
minutes each).

This week you will get an LLM assistant to rebuild the Keras digit
classifier you built in class, for a fictional trucking company that wants
to read handwritten digits on delivery slips, and you will check every stage
of its work.

## Do these in order

1. **Reopen the method guide if you need it.** You read
   [`Rebuild_With_An_LLM_Guide.md`](../../../week1/student_materials/rebuild_with_llm/Rebuild_With_An_LLM_Guide.md)
   in Week 1. The loop (Delegate → Run → Verify → Receipt), the receipt
   format, and the three kinds of hallucination are the same this week.
2. **Make your isolated folder.** Create a new, empty folder outside the
   course folder, and copy the four files from
   [`assistant_folder/`](assistant_folder/) into it. Give your assistant
   that folder only.
3. **Open [`week6_rebuild_with_llm.ipynb`](week6_rebuild_with_llm.ipynb)**
   from this course folder and work through it, Stage 0 to Stage 5.

## What's here

| File | What it is | Does the assistant see it? |
|---|---|---|
| `week6_rebuild_with_llm.ipynb` | Your workspace: prompts, checks, receipts | **No** — it contains the checks |
| `assistant_folder/kestrel_train.npz` | Training images and labels | Yes |
| `assistant_folder/kestrel_test.npz` | Test images and labels | Yes |
| `assistant_folder/project_brief.md` | The business case | Yes |
| `assistant_folder/data_dictionary.md` | What each file and array contains | Yes |

## What you hand in

The notebook, with every check cell run, a receipt for every stage
(Receipts #0–#5), and your two-sentence answer at the end.

## No LLM access?

The notebook's appendix has backup assistant outputs. Use them, run your
checks exactly the same way, and note "used Appendix A#" in your receipts.
