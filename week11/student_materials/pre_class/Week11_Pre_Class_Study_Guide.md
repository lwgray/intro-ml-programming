# Week 11 Pre-Class Study Guide
## Generative AI — LLMs and Diffusion (Course Finale)

**Time required:** ~55 minutes (the downloads run unattended — start them early)
**Goal:** Arrive with intuition for LLMs + diffusion, and all class models pre-downloaded

⚠️ **Critical:** Run `week11_preclass_setup.ipynb` BEFORE class, **on the laptop you'll bring to class**. It installs the two libraries new to this week (`diffusers`, `accelerate`) and downloads ~12GB of models (opt-in Phi-3 adds ~7.6GB). Do not try to download during class.

---

## Where you are in the course

| Week | What you learned | Connection to Week 11 |
|---|---|---|
| 8-9 | CNN + transfer learning | Same `from_pretrained` pattern, scaled up |
| 10 | Encoder transformers (DistilBERT) | Today: decoder transformers (LLMs) |
| **11** | **LLMs + Diffusion** | **NEW: generative models, prompt engineering** |

This is the course finale: the last week of the course.

---

## What to do (~55 minutes)

### Part 1 (CRITICAL): Download all class models (15-25 minutes, mostly unattended)

**Open [`week11_preclass_setup.ipynb`](week11_preclass_setup.ipynb) and Run All — on the SAME laptop you'll bring to class.** It downloads everything both class days need, runs a "say hello" smoke test, and lists the download cache so you can confirm it all landed.

What it downloads and why:

| Model | Download | Used where |
|---|---|---|
| **SmolLM2-1.7B-Instruct** | ~3.4GB | Required — THE class model: Day 1's live prompting and Day 2's RAG demo both run on it |
| **DistilBERT sentiment classifier** | ~0.3GB | Required — Day 1 pair programming (the classic "router" you'll wire to the LLM) |
| **BERT-large NER tagger** | ~1.3GB | Required — Day 1 pair-programming menu option (extract names/places) |
| **BART zero-shot classifier** | ~1.6GB | Required — Day 1 pair-programming menu option (classify with any labels you invent) |
| **Stable Diffusion 1.5** | ~5GB | Required — Day 2's live image generation |
| **Phi-3-mini** | ~7.6GB | Optional — a bigger model to compare against on Day 1 (class runs on SmolLM2). Opt in with `DOWNLOAD_PHI3 = True` if you have ≥16GB RAM or a real GPU |

⚠️ **Why the same laptop matters:** downloads are cached per machine (in `~/.cache/huggingface/hub`), and every notebook on that machine reuses the cache automatically — that's how the class notebooks find the models instantly. A download on a different computer does nothing for class, and cache-cleaning tools wipe it. **Have ~15GB of disk free** (~23GB if you opt into Phi-3), and keep the cache until after class.

If the smoke test prints a hello-like response, you're good.

### Part 2: Read "The Path to ChatGPT" (10 min)

**[`Week11_The_Path_To_ChatGPT_Reading.md`](Week11_The_Path_To_ChatGPT_Reading.md)**

This short read **replaces what used to be the opening lecture** — Day 1 starts assuming you've done it. Arrive knowing the five stops (BERT → GPT-2 → GPT-3 → Stable Diffusion → ChatGPT) and the refrain: *same architecture, different training, different scale.*

### Part 3: Watch the 3Blue1Brown LLM explainer (8 min)

**3Blue1Brown — Large Language Models explained briefly**
https://www.youtube.com/watch?v=LPZh9BOjkQs

⚠️ **This is NOT the transformer video from Week 10.** Week 10's video was *"Transformers (how LLMs work) explained visually"* — the 27-minute deep dive. This one is the short standalone explainer from the same creator (made for the Computer History Museum). It's under 8 minutes — watch the whole thing. Roughly half will feel like earned review after Week 10; the genuinely new part is the **training story**: pretraining at absurd scale, then RLHF.

**Things to extract:**
- An LLM is one enormous function that assigns a probability to **every possible next token**
- Sampling includes randomness — same prompt, different answers (you'll control this as *temperature* in class)
- Pretraining scale: GPT-3's training text would take a human **2,600+ years** to read
- **RLHF**: a second training phase where human feedback flags unhelpful outputs — what turns a text predictor into an assistant

### Part 4: Watch the Computerphile diffusion explainer (17 min)

**Computerphile — How AI Image Generators Work (Stable Diffusion / Dall-E)** — Dr. Mike Pound
https://www.youtube.com/watch?v=1CIpzeNxIhU

A whiteboard walkthrough of exactly the pipeline you'll run live in class.

**Key concepts (each maps to something you'll do in class):**
- **Forward process:** add noise to an image step by step until it's pure noise
- **Reverse process:** train a network to estimate the noise and subtract it, one step at a time
- **Sampling:** start from random noise, denoise repeatedly → a coherent image
- **Text conditioning:** the prompt (as embeddings — Week 10 callback) steers the denoising
- **Classifier-free guidance:** how strongly the image follows your prompt — you'll meet this as `guidance_scale` in the class notebook

### Part 5: Read Hugging Face Diffusers Quick Tour (5 min)

https://huggingface.co/docs/diffusers/quicktour

Just the introduction. Get familiar with `StableDiffusionPipeline`.

---

## Concepts to arrive with

### Q1: What's an LLM?
**Answer:** A decoder-only transformer trained at massive scale to predict the next token. At sufficient scale (billions of parameters, trillions of training tokens), this gives rise to emergent capabilities — reasoning, code generation, dialogue.

### Q2: What's RLHF and why does it matter?
**Answer:** Reinforcement Learning from Human Feedback. Pretraining gives you a smart but unaligned model. Instruction tuning teaches it to follow instructions. RLHF teaches it to be helpful, harmless, honest. **Pretraining made it smart; RLHF made it helpful.**

### Q3: What's "next-token prediction at scale"?
**Answer:** The training objective. Read N tokens, predict the (N+1)th. Compare to actual next token. Update weights via gradient descent. Repeat for trillions of tokens. Out comes a model that can do tasks the trainers never explicitly designed for — emergent capabilities.

### Q4: How does a diffusion model work?
**Answer:**
- Forward: take an image, add Gaussian noise step by step until it's pure noise
- Reverse: train a model to undo ONE step at a time
- Sampling: start with random noise, apply the reverse step ~50 times, get a coherent image

### Q5: What's "latent diffusion"?
**Answer:** Running diffusion in a compressed latent space (~16K dimensions) instead of pixel space (millions). Stable Diffusion uses this — it's why SD runs on consumer hardware while pure-pixel diffusion would be impractical.

### Q6: What's the connection between Week 10 and Week 11?
**Answer:** Same `from_pretrained` pattern. Week 10's encoder transformers (DistilBERT) understand text. Week 11's decoder transformers (LLMs) generate text. Diffusion is a different paradigm — but text conditioning in diffusion uses cross-attention, same mechanism from Week 10.

---

## What you'll do in class

**Day 1 (2.5 hours):**
1. **Recap Week 10:** Encoder transformers vs decoder transformers
2. **LLMs intuitively:** Pretraining → Instruction tuning → RLHF
3. **Live prompting (30 min):** SmolLM2 hands-on. Zero-shot, few-shot, JSON output, temperature — then the hallucination demo
4. **Pair programming (25 min):** with a partner, wire ONE classic model (sentiment / NER / zero-shot) to the LLM — a tiny working app, 15-minute build + demos
5. **How an image generator LEARNS:** the wreck-it and guess-it games — no math, all games — ending on a cliffhanger

**Day 2 (90 min):**
6. **The cliffhanger settles:** a tiny image generator paints from pure static, live — then we break it twice on purpose, then your words steer it
7. **Live image generation:** Stable Diffusion via `diffusers` — the same lessons at full size
8. **RAG:** the real fix for hallucination
9. **Course wrap-up:** From linear regression to image generation in 11 weeks

---

## Common student questions

**"Will I be able to run Stable Diffusion on my laptop?"**
On a GPU (NVIDIA or Apple Silicon): yes — a few seconds per image. On CPU: technically yes but slow (~30-60 sec/image at 256×256) — it still works for the exercises, you'll just wait a bit.

**"How much will this cost?"**
We're using OPEN-SOURCE models (free) running locally. No API charges. The instructor may demo a closed API (Claude, GPT) for comparison — that's instructor-only.

**"Will we learn how to fine-tune an LLM?"**
Conceptually yes, hands-on no. Full LLM fine-tuning needs serious infrastructure. We'll mention LoRA/QLoRA as further reading. The course focus is using LLMs effectively, not training them.

**"Is this the last week of new content?"**
Yes. This is the last week of the course. Its Rebuild with an LLM homework is the last one, and it closes the loop: after this week you know why the assistants you've been checking all term sometimes make things up.

---

## Things you absolutely cannot skip

1. **Run the setup notebook before class, on the laptop you'll bring.** It's ~12GB across five required models (six if you opt into Phi-3) — 200 students downloading at the start of class will tank the room's network.
2. **Read "The Path to ChatGPT."** It's 10 minutes and it replaced the opening lecture — Day 1's open assumes you've done it.
3. **Watch both videos.** The LLM one is 8 minutes; the diffusion one is 17. Both map directly onto the live demos.

---

## Pre-class checklist

- [ ] Ran `week11_preclass_setup.ipynb` on the laptop I'll bring to class — smoke test passed
- [ ] Cache listing shows SmolLM2, DistilBERT-SST2, the NER + zero-shot classifiers, Stable Diffusion (+ Phi-3 if you opted in)
- [ ] HF account active
- [ ] Read *The Path to ChatGPT* (10 min) — can recite the five stops and the refrain
- [ ] Watched *Large Language Models explained briefly* (3B1B, 8 min)
- [ ] Watched the Computerphile diffusion video (17 min)
- [ ] Skimmed Hugging Face Diffusers Quick Tour
- [ ] ~15GB of disk was free before running the setup notebook (~23GB with the Phi-3 opt-in)

---

## Reading list (continued learning post-course)

After the course ends, if you want to go deeper:

**LLMs:**
- Karpathy "Let's build GPT" video — implement a tiny GPT from scratch
- Hugging Face course (free): https://huggingface.co/learn
- "The Annotated Transformer" (Harvard NLP)

**Diffusion:**
- Lilian Weng's blog post on diffusion (math-heavy but excellent)
- Hugging Face Diffusers documentation

**LLM applications:**
- LangChain documentation (LLM orchestration)
- LlamaIndex (RAG patterns)
- Anthropic's prompt engineering guide

---

**See you in class — course finale.** Bring your most ambitious questions about modern AI; we'll answer as many as time allows.
