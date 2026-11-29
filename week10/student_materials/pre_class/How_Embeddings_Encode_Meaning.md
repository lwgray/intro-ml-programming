# How Embeddings Encode Meaning

*A short companion to the [From Words to Vectors primer](Week10_Words_To_Vectors_Primer.md) — read this if you're wondering how a list of numbers can possibly capture what a word* means.

---

A neural network can only do math on numbers, so every word has to become a list of numbers (for DistilBERT, 768 of them). That list is called an **embedding**. The obvious question: how can a list of numbers possibly capture what a word *means*?

Here's the whole idea in five steps.

---

## Step 1 — You already do this

Read these three sentences:

> She poured the **tesgar** into her mug.
>
> The **tesgar** was too hot to drink.
>
> He takes his **tesgar** black.

You now know a tesgar is coffee. Nobody defined it, you've never seen one — you figured it out **entirely from the words standing around it.**

That's the key idea, and it's the whole basis of embeddings:

> **A word's meaning is the company it keeps.**

---

## Step 2 — So we write down the company

The computer reads billions of sentences and, for each word, keeps a tally of which other words show up near it:

```
cat    → purred, fur, fed, sleeping, meowed, ...
kitten → purred, fur, fed, sleeping, meowed, ...
engine → oil, roared, fixed, parts, ...
```

---

## Step 3 — Similar company means similar meaning

Notice `cat` and `kitten` have almost the same list, and `engine` has a completely different one.

**This is where the semantics comes from** — not from any definition, just from the overlap in those lists.

Notice too that `cat` and `kitten` never had to appear in the *same* sentence. They just have to hang out with the same crowd.

---

## Step 4 — Now shrink it

That tally has one slot for every word in the vocabulary — about 30,000 numbers per word, almost all zeros. Way too big and clumsy. So we compress it down to a few hundred numbers.

**This step is where the magic happens.** There isn't enough space for every word to get its own private slots, so words are **forced to share**. The only way to fit is to let similar words reuse the same numbers — which means the computer has to figure out which words are similar and file them together.

Compression forces it to *group*.

---

## Step 5 — How the numbers actually get made

Every word starts with a completely **random** list of numbers — pure nonsense, no meaning at all. Then the computer reads sentence after sentence, and each time it makes an adjustment:

- words that showed up near each other → nudge their numbers to be **more alike**
- words that never appear together → nudge them to be **less alike**

Each nudge is tiny. But after billions of sentences, the words sort themselves into neighborhoods. `cat` and `kitten` end up with nearly identical numbers — not because anyone told the model they're related, but because they kept getting nudged toward the same crowd.

---

## That's it

An embedding is a **compressed record of the company a word keeps.** Similar company → similar numbers.

When we say "cat and kitten are close in embedding space," we're really saying **"these two words are used in the same situations"** — and it turns out that's most of what meaning is.

> **Fun consequence:** because words are positioned by relationship, you can do arithmetic on them. `king − man + woman` lands right next to `queen`. Nobody programmed that — it fell out of the grouping.

---

## See it for yourself

- **[TensorFlow Embedding Projector](https://projector.tensorflow.org)** — start here. Real word embeddings in 3D. Search "cat" and watch its nearest neighbors light up. Ten minutes here is worth a lot of reading.
- **[The Illustrated Word2vec](https://jalammar.github.io/illustrated-word2vec/)** by Jay Alammar — the friendliest visual walkthrough of how these get trained.
- **[Semantle](https://semantle.com)** — a daily word game where your guesses are scored by *embedding similarity*. You'll feel the geometry within a couple of rounds.
- **[3Blue1Brown — "Transformers, the tech behind LLMs"](https://www.youtube.com/watch?v=wjZofJX0v4M)** (from your pre-class primer) — the opening section shows word vectors geometrically.
