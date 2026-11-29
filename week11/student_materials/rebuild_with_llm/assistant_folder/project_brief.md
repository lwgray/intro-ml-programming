# Project Brief — Quillfield Instruments: The AI Help Desk Bot

*Quillfield Instruments is a fictional company created for this course. Its
policies, people and documents are invented for teaching.*

## The business

Quillfield Instruments makes laboratory measurement equipment. Its 1,500
staff (about 1,200 employees and 300 contractors) use internal AI tools
every day, and they send the company's small AI help desk a steady stream of
the same questions: which models are approved, how to get a GPU, how long
prompts are kept, and so on.

## The request

The help desk wants a small **question-answering bot** that answers staff
questions from Quillfield's eight short policy pages, which are in the
`docs/` folder. It should work the way a careful help desk person works:
find the right policy page, read it, and answer from it.

**The rule the help desk cares about most.** The policy pages are the only
source of truth. The bot must answer **only** from what the pages say. When
the pages do not cover a question, the bot must say **"Not in the
documents"**, so that the question goes to a person instead. A confident
wrong answer is worse than no answer, because staff will act on it.

## The technical constraints

- The bot must run on a company laptop, so it uses the approved local
  language model, `HuggingFaceTB/SmolLM2-1.7B-Instruct`, which is already
  downloaded on every laptop. No outside AI services, and no new downloads.
- Answers must be repeatable: the same question should get the same answer
  every time.

## What the help desk wants back

1. The bot: a retriever that picks the right policy page for a question, and
   a step that answers from that page.
2. Its answers to the eight test questions in `questions.csv`, collected from
   real help desk tickets.
3. An honest account of how well it did, and a short plain-language summary
   the help desk manager can share.
