# Before Class: The Path to ChatGPT (10-minute read)

*This short reading replaces what used to be the opening lecture of Week 11 — read it before Day 1 so
class can start with the good stuff. There's an interactive version of the timeline on the Week 11
companion page (your instructor will share the link): click each stop, then come to class.*

---

## The story in one line

**Same architecture, different training, different scale.** That's the whole four-year path from a
research model to the fastest-growing consumer product in history. Watch for that refrain at every stop.

## The five stops

**2018 — BERT.** Encoder-only, 110 million parameters. Trained by *masked language modeling* — hide some
words, predict them. This is Week 10's family: it made machines **understand** text and kicked off the
pretrained-transformer era. But it can't generate a sentence.

**2019 — GPT-2.** Decoder-only, 1.5 billion parameters — more than ten times BERT. Trained on exactly one
job: **predict the next token.** For the first time, a model wrote genuinely coherent paragraphs — good
enough that OpenAI initially delayed the full release out of misuse concerns. A generative model spooking
its own creators was new.

**2020 — GPT-3.** The same decoder-only idea, the same next-token objective — just **bigger: 175 billion
parameters.** And here's the surprise that still isn't fully explained: at that scale, the model started
doing things nobody trained it to do — translating, writing code, doing arithmetic, following
instructions from a couple of examples. New behavior *showed up* with size. Hold that mystery; Day 1
gives it a name and real time.

**August 2022 — Stable Diffusion.** The *other* pillar: open-source, free, run-it-yourself **image
generation**. You will run this exact model live in class.

**November 2022 — ChatGPT.** OpenAI took a GPT-3.5 model, tuned it with **RLHF** (reinforcement learning
from human feedback — Day 1 explains it properly), and wrapped it in a chat box. **100 million users in
two months** — the fastest-growing consumer product in history at that point.

## Why 2022 is called "the inflection"

Count the days: Stable Diffusion in August, ChatGPT in November — inside a window of about **100 days**,
the public got both pillars of generative AI at once. A machine that writes, and a machine that paints.
That's the moment AI stopped being a research topic and became a dinner-table topic — and it's the
technology you'll have running on your own screen this week.

## One more thing to skim: who owns the models?

Models come in two camps. **Closed** (GPT-4, Claude, Gemini): the frontier, but API-only — you rent
capability, never touch the weights. **Open-weight** (Llama, Mistral, Phi, Gemma, SmolLM2, Qwen): you
download the actual weights, run them offline, fine-tune them, ship them. In class we run open models —
**SmolLM2-1.7B** (Hugging Face) as the class model, with **Phi-3-mini** (Microsoft) as an optional
upgrade — because we can actually download and drive them. Why those two and not some others? That's a surprisingly good question about *policy, not
benchmarks* — and it's a 2-minute story your instructor will tell while the first model loads.

---

**Checklist before Day 1:**
- [ ] I can recite the five stops: BERT → GPT-2 → GPT-3 → Stable Diffusion → ChatGPT
- [ ] I can say the refrain: *same architecture, different training, different scale*
- [ ] I know why 2022 is "the inflection" (two pillars, ~100 days)
- [ ] I clicked through the timeline card on the companion page
