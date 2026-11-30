"""Bake the week 11 model weights (HF_HOME cache) into the image.

This is the whole point of the per-week launchable: nothing downloads on class
day. The set mirrors week11_preclass_setup.ipynb (the laptop path) so the GPU
fallback and the laptops run the same models. LLM weights are fetched with
snapshot_download (no RAM cost in CI); Stable Diffusion goes through
from_pretrained because its repo also carries ~25 GB of .ckpt/variant files a
blind snapshot would pull in.
"""

from huggingface_hub import snapshot_download

SKIP = ['*.gguf', '*.onnx*', 'onnx/*']

# THE class model: every week 11 notebook (live session, pair programming,
# day 2, rebuild homework) uses it.
snapshot_download('HuggingFaceTB/SmolLM2-1.7B-Instruct', ignore_patterns=SKIP)

# Phi-3-mini (the notebooks' optional contrast model, ~7.6 GB) is deliberately
# NOT baked in: with it, the image was large enough that Brev's setup step timed
# out pulling it and showed "Build failed" (Nov 30 2026). Choosing Phi-3 in a
# notebook on Brev downloads it on demand.

# Stable Diffusion 1.5 (day 2). The original runwayml repo was taken down; the
# Hub redirects both runwayml/ and sd-legacy/ ids to
# stable-diffusion-v1-5/stable-diffusion-v1-5. The notebooks use sd-legacy.
from diffusers import StableDiffusionPipeline

StableDiffusionPipeline.from_pretrained('sd-legacy/stable-diffusion-v1-5')

# Day 1 pair programming wires classic models to the LLM through bare
# pipeline() calls: sentiment (DistilBERT SST-2), NER (BERT-large) and
# zero-shot (BART-large-MNLI). Soft-fail so a missing default can't break CI.
from transformers import pipeline

for task in ['sentiment-analysis', 'ner', 'zero-shot-classification']:
    try:
        pipeline(task)
    except Exception as e:
        print(f'skipping pipeline({task!r}) prefetch: {e}')

print('week11 prefetch complete')
