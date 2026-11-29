# Rebuilding With an LLM — The Method Guide

**Read this once, in Week 1 (about 20 minutes).** Every week of the course
ends with a "Rebuild with an LLM" homework, and every one of them uses the
method in this guide. Keep it open while you work; later weeks will point
back here instead of repeating it.

---

## 1. Why this homework exists

In class each week, you build a machine learning pipeline by hand, one line
at a time, until you understand what every line does. At work, you will
rarely build one that way. You will ask an **LLM assistant** (a large
language model such as GitHub Copilot, ChatGPT, Claude, or Gemini) to write
the code, and you will spend your time directing it and checking its work.

That takes two skills, and this homework practices both every week:

1. **Getting the assistant to build the pipeline.** Knowing what to ask for,
   in what order, with what context, so it produces something useful.
2. **Knowing whether it built it right.** Assistants are fast, fluent, and
   usually helpful. They are also sometimes wrong in ways that look exactly
   like being right. You are the person who signs off on the result, so you
   need a reliable way to tell the difference.

The homework is always a **rebuild**: the assistant rebuilds the same kind of
pipeline you built in class, on a slightly different dataset. That gives you
a built-in answer key. You already know roughly what an honest result looks
like, because you produced one yourself.

---

## 2. One-time setup

### Pick an assistant

Any LLM assistant works. There are two kinds, and both are fine:

- **A chat assistant** (for example ChatGPT, Claude, or Gemini in a browser,
  or Copilot Chat without workspace access). You paste text in, it writes
  code back, and **you** copy the code into a notebook and run it.
- **An agentic assistant** (for example Copilot in agent mode, Cursor, or
  Claude Code). It can open files in a folder you choose, write code, and
  run that code itself.

### Make an isolated folder — every week

Each week's homework comes with an `assistant_folder/` containing only what
the assistant is allowed to see: the data file and the project documents.

1. Create a **new, empty folder** somewhere outside the course folder (for
   example, `week1_rebuild_work` on your desktop).
2. Copy **only the contents of `assistant_folder/`** into it.
3. **Agentic assistant:** open *that* folder as its workspace, never the
   course folder. **Chat assistant:** paste the project documents into the
   chat at the start of the conversation.

**Why this matters.** An agentic assistant reads every file it can see. The
homework notebook contains the checks, and the instructor folders contain the
answers. An assistant that has read the checks is not being tested; it has
been handed the answers. Keep it in its own folder.

The homework notebook itself stays in the course folder. That is where you
run your checks and keep your record.

---

## 3. The loop: Delegate → Run → Verify → Receipt

You will repeat four steps for every stage of the pipeline (load the data,
split it, train, evaluate, summarize).

### Step 1 — Delegate: one stage at a time

Send the assistant the prompt for **one** stage. Do not ask for the whole
pipeline in one message. A full pipeline in one reply is a wall of code you
cannot check line by line, and a mistake in step two quietly corrupts
everything after it. One stage at a time keeps every mistake small and
findable.

Every prompt in the homework ends with the same two sentences. Always keep
them:

> Before writing code, explain your plan in a few bullets, including any
> risks you see with this data. After running, summarize what you found and
> list every judgment call you made.

These sentences make the assistant show its **reasoning** (the plan) and its
**claims** (the summary), not just its code. Those are three separate things,
and each one gets checked:

- **The plan** tells you what it intended to do.
- **The code** is what it actually did.
- **The claims** are what it says happened.

They do not always agree.

### Step 2 — Run

Run the assistant's code, or let an agentic assistant run it, and look at the
real output. If the code fails with an error, paste the error message back
to the assistant and ask it to fix the code. That exchange is part of your
record. In this homework the assistant writes the pipeline code. Your job is
to direct it, and to fix things by telling it what is wrong.

### Step 3 — Verify: run your own checks

After each stage, the homework notebook gives you a few **checks**: short
questions you answer by running a line or two of code yourself, or by reading
the assistant's code carefully. A check either confirms the assistant's work
or catches a problem. **Both outcomes count as success.** A check that comes
back "confirmed, it was right" is a real result, not a waste of time.

If you are not sure how to write a check, every coded check has a **hint
ladder** with four rungs: a nudge, the tool to use, a fill-in-the-blank, and
finally the full code. Opening hints costs you nothing, including the last
rung. The point of the homework is that no check gets skipped, not that you
write every line from memory. What stays yours is running the check, reading
the output, and making the call.

### Step 4 — Receipt: write down what happened

For each stage, file a **receipt**: a short record of what you asked, what
the assistant said, what you checked, and what you decided. The format is
in Section 5.

---

## 4. Hallucinations — the lesson that runs through every week

### What a hallucination is

A **hallucination** is a confident statement from an LLM that is not backed
by any evidence. It might be a number no code ever printed, a fact about
your data that the assistant never checked, or a function that does not
exist. Hallucinations are dangerous because they come in the same fluent,
confident voice as the assistant's correct answers. There is no change in
tone to warn you.

### Why it happens (the short version)

An LLM writes by predicting what text would plausibly come next, based on
an enormous amount of text it read during training. "Plausible" and
"checked" are not the same thing. If the assistant has read a thousand
tutorials about a dataset like yours, it can produce a very plausible number
for *your* data without ever having looked at your data. In Week 11 you will
see exactly how this prediction works, and why it produces this behavior.
Until then, you only need to recognize it.

### The three kinds you will meet most often

1. **The remembered answer.** The assistant recognizes something familiar,
   such as a well-known dataset or a common type of problem, and reports what
   usually happens instead of what happened to you. The number sounds right
   because it *is* right for the other dataset it remembers.
2. **The narrated result.** The summary describes results ("the model is
   accurate to within $X", "feature Y is the strongest driver") that no
   output actually shows. With a chat assistant this is especially easy:
   it cannot run the code, but it may still describe what the code "will
   show."
3. **The invented tool.** A function, argument, or library version that does
   not exist, or no longer exists. This is rare with the basic scikit-learn
   code in the early weeks, and much more common in the later deep learning
   weeks, where libraries change quickly.

### The rule

> **No output, no claim.** Every number and every factual statement in your
> final work must trace to an output you can point at.

When you check the assistant's summary, go through it sentence by sentence
and ask: *which output shows this?* If nothing does, the sentence is either
a hallucination or an unsupported guess. Either way, it does not go into
your report until you have checked it.

### The opposite mistake

Most of what a good assistant tells you will be correct. Rejecting good
advice because "AI can't be trusted" is also an error, and it costs you the
time the assistant could have saved you. The goal is not suspicion; it is
**evidence**. Accept what your checks confirm, reject what your checks
disprove, and fix what is almost right.

---

## 5. The receipt

Copy this block once per stage into the notebook's receipt cell:

```
### Receipt #N — <short title>
ASKED    : <what you asked the assistant, in one line>
SUGGESTED: <what it did or claimed — a short quote, copied exactly>
CHECK    : <the check you ran>
EVIDENCE : <the output that settles it — a number, a printed line, a plot>
VERDICT  : ACCEPT | REJECT | MODIFY(<what you changed>) | UNTESTABLE(<data needed>)
OUTCOME  : <what happened next because of this decision>
```

### The four verdicts

- **ACCEPT** — the assistant's work passed your check. Still record the
  evidence: confirming good work is a result.
- **REJECT** — your check failed it, and you can point to the output that
  shows the failure.
- **MODIFY(what you changed)** — the work was almost right, and one named
  change fixed it. Put the change inside the parentheses. This is the most
  common verdict in real work.
- **UNTESTABLE(data needed)** — the claim cannot be checked with the data
  you have. You neither accept it nor argue with it; you set it aside and
  name the data that would settle it.

### The rules

1. **No evidence, no receipt.** "It seemed wrong" is not evidence. A printed
   number is.
2. **Quote the assistant exactly.** Copy its words; don't paraphrase them.
   A paraphrase quietly mixes your interpretation into the evidence.
3. **Don't sign what you can't explain.** If you don't understand a
   suggestion, ask the assistant to explain it in plain language first, then
   check it. Not understanding something is fine; nodding along is not.

### A worked example (not from this week's homework)

```
### Receipt #1 — Row count
ASKED    : Load the CSV and show me its shape.
SUGGESTED: "The dataset has 1,200 rows and 6 columns."
CHECK    : Ran df.shape myself.
EVIDENCE : (1200, 6)
VERDICT  : ACCEPT
OUTCOME  : Moved on to the split.
```

A receipt takes about a minute to write. Over a project, receipts turn "the
AI told me to" into "here is the evidence I checked."

---

## 6. When something goes wrong

- **The assistant's code throws an error.** Paste the full error message
  back and ask it to fix the code. Log it in that stage's receipt.
- **The assistant refuses, or gives a vague answer.** Rephrase with more
  specifics: name the column, the file, and the output you want.
- **You have no working LLM access.** Each homework notebook ends with an
  appendix of representative assistant outputs. Use those, run your checks
  on them exactly as if your own assistant had written them, and note the
  substitution in your receipts.
- **Your assistant gets everything right on the first try.** Your checks
  still run, and your receipts will say ACCEPT with evidence. That is a
  complete homework.

---

## 7. What you hand in each week

- The homework notebook, with every check cell run.
- Your receipts (at least one per stage).
- Your short reflection at the end of the notebook.
