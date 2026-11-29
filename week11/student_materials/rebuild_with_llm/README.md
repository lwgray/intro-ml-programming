# Week 11 Homework — Rebuild with an LLM

**Time:** about 60–75 minutes.

This week you will get an LLM assistant to rebuild the Day 2 RAG system
(retrieve a document, then answer from it) as a help desk bot for a
fictional company, and you will check every stage of its work. The bot runs
on SmolLM2, the same model you drove in class.

This is the week the homework comes full circle. Since Week 1 you have been
catching your assistant's hallucinations. This time you will watch the same
kind of model produce them inside your own pipeline, see why they happen,
and test whether the standard fix really fixes them.

## Do these in order

1. **Keep the method guide open.** You read
   [`Rebuild_With_An_LLM_Guide.md`](../../../week1/student_materials/rebuild_with_llm/Rebuild_With_An_LLM_Guide.md)
   in Week 1 (Delegate → Run → Verify → Receipt, receipts, and the three
   kinds of hallucination). This notebook does not repeat it.
2. **Make your isolated folder.** Create a new, empty folder outside the
   course folder, and copy everything in [`assistant_folder/`](assistant_folder/)
   into it: the two documents, `questions.csv`, and the `docs/` folder. Give
   your assistant that folder only.
3. **Open [`week11_rebuild_with_llm.ipynb`](week11_rebuild_with_llm.ipynb)**
   from this course folder and work through it, Stage 0 to Stage 5.

You need SmolLM2-1.7B-Instruct on your laptop, which the Week 11 pre-class
setup notebook already downloaded. Nothing new is downloaded.

## What's here

| File | What it is | Does the assistant see it? |
|---|---|---|
| `week11_rebuild_with_llm.ipynb` | Your workspace: prompts, checks, receipts | **No** — it contains the checks |
| `assistant_folder/project_brief.md` | The business case | Yes |
| `assistant_folder/data_dictionary.md` | What each file is | Yes |
| `assistant_folder/questions.csv` | The eight test questions | Yes |
| `assistant_folder/docs/` | The eight policy pages | Yes |

## What you hand in

The notebook, with every check cell run, a receipt for every stage
(Receipts #0–#5), and your two-sentence answer at the end.

## No LLM access?

The notebook's appendix has backup assistant outputs. Use them, run your
checks exactly the same way, and note "used Appendix A#" in your receipts.
(The backup code still runs SmolLM2 on your laptop, so you see real
answers.)
