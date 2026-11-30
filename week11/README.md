# Week 11 — Generative AI: LLMs, Diffusion & the Course Finale

This is the finale — the week most students enrolled for. Across two sessions students learn how ChatGPT-style LLMs actually work (decoder-only transformers, next-token prediction, RLHF), prompt a real model live, build the entire training story of an image generator through games (Day 1), then watch a real tiny diffusion model paint pictures out of static live — break it, steer it, scale it to Stable Diffusion — and ground hallucination away with RAG (Day 2). Then the whole 11-week arc snaps shut on one idea: from Week 1's linear regression to today's image generation, **it's all gradient descent on a loss function.**

## At a Glance

| | |
|---|---|
| **Topic** | Generative AI: large language models (decoder-only transformers, prompting patterns) + diffusion image generation, ending with the course finale wrap-up |
| **Datasets** | None — this week runs on pretrained models: `HuggingFaceTB/SmolLM2-1.7B-Instruct` (THE class model; `microsoft/Phi-3-mini-4k-instruct` is the optional contrast), `sd-legacy/stable-diffusion-v1-5`, and DistilBERT SST-2 (+ NER, BART zero-shot) for Day 1 pair programming |
| **Frameworks** | Hugging Face `transformers` + `diffusers`, PyTorch |
| **Structure** | Pre-class (~30 min, includes a **required** LLM pre-download) - Day 1 live session (2.5 hr: LLMs + pair programming + how the painter learns) - Day 2 live session (90 min: the painter paints + RAG + course landing) - Light post-class replay |
| **Compute** | Designed for students' own laptops (SD 1.5 runs fp32 on Apple Silicon at ~5–6 s/img, or slowly on CPU). This Brev launchable is the GPU fallback: every model the week uses is already cached in the image |

> ⚠️ **Model cautions:** On your own laptop, pre-download via `pre_class/week11_preclass_setup.ipynb` (on this Brev launchable the required models are already cached, so you can skip it) — SmolLM2 (~3.4GB) + SD 1.5 (~5GB) required; Phi-3 (~7.6GB) optional, ≥16GB RAM only, and not pre-cached on Brev (choosing it there downloads it on demand). Never download during class. Stable Diffusion 1.5 lives at `sd-legacy/stable-diffusion-v1-5` — the original `runwayml` repo was taken down; today the Hub redirects both `runwayml/…` and `sd-legacy/…` to `stable-diffusion-v1-5/stable-diffusion-v1-5` (checked Nov 2026). Two big models never share memory: Day 1 never loads SD; Day 2 frees SD before loading the LLM for RAG.

## What Students Learn

- **Decoder-only transformers** — the same Q/K/V attention from Week 10 with one change (causal masking), why generation is autoregressive, and why ChatGPT streams word-by-word (not a UI trick)
- **The 3-stage training stack** — pretraining → supervised fine-tuning → RLHF, held together by the key phrase "Pretraining made it smart. RLHF made it helpful," plus emergent capabilities framed honestly (observed, not fully understood)
- **The four core prompting patterns**, live on SmolLM2 — zero-shot, few-shot, structured JSON output, and temperature — plus the week's most important safety lesson: watching a confident **hallucination** and internalizing *verify outputs, use RAG for facts, humans review at high stakes*
- **Diffusion intuitively** — fogging a photo hands you its answer key for free (no human labels); the network learns exactly ONE skill: predict the noise (`noise_pred = model(x, t)`); a dumb fixed loop — ask, subtract a slice, sprinkle back — does the painting; latent diffusion and CLIP text conditioning reuse the *same* cross-attention from Week 10
- **Live image generation** with Stable Diffusion 1.5 — style prompting, negative prompts, and `guidance_scale` as practical control knobs, with student-suggested prompts generated on the spot
- **The multimodal frontier** (homework, via companion card 12) — CLIP's shared image/text embedding space and zero-shot classification on the class's own generated images
- **The course through-line** — Week 1's line-through-points and Week 11's images-from-static are the same move: define a loss, compute gradients, update weights, repeat

## Day 1 — Live Session (2.5 hours): LLMs + Pair Programming + How the Painter Learns

| Time | Block |
|---|---|
| 0:00–0:12 | Open (the 2022 inflection) · Week 10 retrieval · model load — SmolLM2, the class model |
| 0:12–0:42 | The training stack (base vs instruct, measured) · four prompting patterns live |
| 0:42–0:52 | The hallucination demo — two acts · **protected, never skipped** |
| 0:52–1:17 | Pair programming — wire a classic model (sentiment / NER / zero-shot) to the LLM |
| 1:17–1:27 | Break |
| 1:27–2:07 | Diffusion, by hand — `diffusion_by_hand.html` **Tabs 1–2**: the wreck-it and guess-it games, the answer-key revelation, the ONE TRAINING REP board card |
| 2:07–2:15 | The real machine (companion card 09) + the three-promise **cliffhanger** — Day 1's ending |
| 2:15–2:30 | Homework + buffer |

## Day 2 — "The Machine That Paints": Generation Live + RAG + the Course Landing

Day 1 ends on a cliffhanger — can a network that only guesses nudges PAINT? Day 2 settles it live: a tiny embedded diffusion model (`paint_by_hand.html`, 16×16, trained on four sprite families, weights shipped in the file) paints from static, gets broken twice on purpose, and steers by caption; Stable Diffusion then repeats every lesson at full size (steps ladder, seed game, guidance + negative prompts); RAG pays the hallucination IOU; and the course lands.:

1. A demo isn't a product → clearer prompts get you far, but who sets the model's rules? (**system vs user roles**)
2. Clear instructions still won't match your exact format → show it examples (**in-context learning**, the deep *why* behind Day 1's few-shot)
3. A human-readable label isn't machine-readable data (**structured output**) → format's fixed but hard reasoning still flops (**chain-of-thought**)
4. None of it fixes the deepest problem: the model doesn't *know*, it predicts (**hallucination, mechanistically**) → so hand it the open book (**RAG** — which Day 1 only *named*)
5. The punchline the course was built to deliver: you own a reliable **classic** model AND a flexible **generative** one — the future is **composing** them (DistilBERT sentiment + SmolLM2 in ONE pipeline), shipped responsibly (cost, latency, trust)

- [paint_by_hand.html](student_materials/day2_live_session/paint_by_hand.html) · [from_demo_to_product.html](student_materials/day2_live_session/from_demo_to_product.html)
- Live notebook: [week11_day2_generation.ipynb](student_materials/day2_live_session/week11_day2_generation.ipynb) (SD + steps ladder + seed game + RAG)

## Materials Map

- **Pre-class** (~30 min — do this **before** Day 1):
  - [Week11_Pre_Class_Study_Guide.md](student_materials/pre_class/Week11_Pre_Class_Study_Guide.md) — intuition primer
  - [Week11_The_Path_To_ChatGPT_Reading.md](student_materials/pre_class/Week11_The_Path_To_ChatGPT_Reading.md) — the 10-minute reading that replaced the opening lecture
  - [week11_preclass_setup.ipynb](student_materials/pre_class/week11_preclass_setup.ipynb) — the **required** model download on your own laptop (SmolLM2 ~3.4GB + SD 1.5 ~5GB; Phi-3 ~7.6GB optional). The required models are already done for you on this Brev launchable
- **Day 1 live session:**
  - [week11_live_session.ipynb](student_materials/day1_live_session/week11_live_session.ipynb) — the primary notebook
  - [diffusion_by_hand.html](student_materials/day1_live_session/diffusion_by_hand.html) · [inside_generation.html](student_materials/day1_live_session/inside_generation.html) — the diffusion games and the companion cards
  - [Week11_Student_Workbook.md](student_materials/day1_live_session/Week11_Student_Workbook.md) - [Week11_Generative_AI_Cheat_Sheet.md](student_materials/day1_live_session/Week11_Generative_AI_Cheat_Sheet.md) - [Week11_Glossary.md](student_materials/day1_live_session/Week11_Glossary.md)
- **Day 1 pair programming:**
  - [week11_pair_programming.ipynb](student_materials/day1_pair_programming/week11_pair_programming.ipynb)
- **Day 2 live session:**
  - [week11_day2_generation.ipynb](student_materials/day2_live_session/week11_day2_generation.ipynb) · [paint_by_hand.html](student_materials/day2_live_session/paint_by_hand.html)
- **Post-class** (~20 min — deliberately light):
  - Post-class is deliberately light after the 2026-08-10 restructure: replay the two in-class apps + companion card 10 + [Continued Learning Resources](student_materials/post_class/Week11_Continued_Learning_Resources.md).
  - [Week11_Self_Assessment.md](student_materials/post_class/Week11_Self_Assessment.md) - [Week11_Continued_Learning_Resources.md](student_materials/post_class/Week11_Continued_Learning_Resources.md)

**Rebuild with an LLM** — [student_materials/rebuild_with_llm/](student_materials/rebuild_with_llm/) ([README](student_materials/rebuild_with_llm/README.md)) — homework, not taught in class (60–75 min; the method is the one students read in Week 1's [Rebuild_With_An_LLM_Guide.md](../week1/student_materials/rebuild_with_llm/Rebuild_With_An_LLM_Guide.md))

- [week11_rebuild_with_llm.ipynb](student_materials/rebuild_with_llm/week11_rebuild_with_llm.ipynb) — the student directs an LLM to rebuild the Day 2 RAG cell (word-overlap retriever + SmolLM2, greedy) as a help desk bot for "Quillfield Instruments" (eight short policy pages, eight test questions, one planted question that no page answers), checks every stage, and files Receipts #0–#5. The week's payoff: students watch the pipeline's own model invent answers and a nonexistent library class, then explain why in Day 1's next-token terms
- [assistant_folder/](student_materials/rebuild_with_llm/assistant_folder/) — the only files the assistant may see

### Reference

- [Appendix_J_Generative_AI_Cookbook.md](appendices/Appendix_J_Generative_AI_Cookbook.md) — the week's reference guide

## The Sentences Students Leave With

Together these lines are the week (and the course) in miniature:

- **"Encoders understand. Decoders generate."** — the bridge from Week 10 to Week 11
- **"Pretraining made it smart. RLHF made it helpful."** — the training stack in one breath
- **The model is confidently wrong *by design*, not by error** — verify outputs, use RAG for facts, humans review at high stakes
- **Diffusion decomposes one impossible problem (noise → image) into ~1000 easy ones (denoise one notch)**
- **"Foundation models for every modality"** — the same handful of ideas, applied everywhere
- **"It's all gradient descent on a loss function."** — Week 1 to Week 11, the same move every time
- **"Go build things."** — the last full sentence of the course

## Where This Week Fits

- **Builds on:** Week 10 — encoder transformers (DistilBERT) that *understand* text; this week adds the decoder-only family that *generates*, reusing the same `from_pretrained` workflow from Weeks 9–10
- **Sets up:** the end of the course — the last Rebuild with an LLM homework (done knowing *why* assistants hallucinate) — plus the post-class portfolio piece (combine ≥2 models into one app of your own). **Go build things.**
