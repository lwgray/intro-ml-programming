# Brev Launchables for intro-ml-programming

**Five Launchables, one per prebuilt Docker image** (each covers one part of
the course). Every dataset and model those weeks need is baked into the image
at build time, so instances boot warm — nothing downloads on class day.

For keeping this repo in sync with the course source, rebuilding images, and
re-testing every notebook, see [MAINTAINING.md](MAINTAINING.md).

Modeled on NVIDIA's [accelerated-computing-hub](https://github.com/NVIDIA/accelerated-computing-hub)
Brev architecture: each week has a `weekN/brev/docker-compose.yml`, and each
Launchable points at the first week of its image (week 1, 6, 8, 10, 11), shared entrypoint scripts live in [`brev/`](../brev/), and the images
are defined by the multi-target [`brev/images/dockerfile`](../brev/images/dockerfile).

## The five images

| Image (ghcr.io/lwgray/…) | Weeks | Base | Baked in |
|---|---|---|---|
| `intro-ml-part1` | 1–5 | CPU, python 3.12 | sklearn stack; California Housing, Boston, Adult (OpenML cache), titanic (seaborn cache), UCI offline copies in `/opt/data/uci` |
| `intro-ml-part2` | 6–7 | CPU + torch-cpu + Keras 3 | MNIST, Fashion-MNIST, CIFAR-10 (Keras cache) |
| `intro-ml-vision` | 8–9 | CUDA + torch + Keras 3 + transformers | Keras datasets; MobileNetV2/ResNet50/EfficientNetB0/Xception weights; CLIP; Bingsu/Cat_and_Dog. (The `flowers/` subset ships in the repo itself.) |
| `intro-ml-transformers` | 10 | CUDA + torch + transformers + datasets | DistilBERT (+SQuAD), GPT-2, T5-small, pipeline defaults; AG News, IMDB |
| `intro-ml-genai` | 11 | CUDA + torch + transformers + diffusers | SmolLM2-1.7B-Instruct (the class model), Stable Diffusion 1.5 (`sd-legacy`), sentiment / NER / zero-shot pipeline defaults |

Caches are wired image-wide via `SCIKIT_LEARN_DATA`, `SEABORN_DATA`,
`KERAS_HOME`, and `HF_HOME` (all under `/opt/caches`), so notebooks need no
modification. Keras runs on the PyTorch backend (`KERAS_BACKEND=torch`).

## One-time setup

1. **Publish the images.** Push to `main` (or run the *Build Brev images*
   workflow from the Actions tab). The workflow builds all five targets and
   pushes to ghcr.io.
2. **Make the packages public.** ghcr packages are private by default and Brev
   pulls anonymously. For each of the five packages on GitHub → Profile →
   Packages → *(package)* → Package settings → Change visibility → Public.
   You only do this once per package.
3. Log in at [brev.nvidia.com](https://brev.nvidia.com) and select the course
   organization (**John-Deere2-Brev** — the id `org-3GEOHo3h2VY4OKS8zInjIuMsuGa`
   is the same org; pick whichever the org switcher shows).

## The five Launchables

| Launchable | Weeks | Compose file (`https://github.com/lwgray/intro-ml-programming/blob/main/…`) | Instance (as of Nov 30 2026) | ~$/hr | Disk |
|---|---|---|---|---|---|
| `intro-ml-part1` | 1–5 | `week1/brev/docker-compose.yml` | CPU · GCP n2-standard-4 (4 vCPU / 16 GiB) | 0.24 | 64 GiB |
| `intro-ml-part2` | 6–7 | `week6/brev/docker-compose.yml` | CPU · GCP n2-standard-4 | 0.24 | 64 GiB |
| `intro-ml-vision` | 8–9 | `week8/brev/docker-compose.yml` | GPU · AWS g6.xlarge (1× L4 24 GB, 4 vCPU / 16 GiB) | 0.99 | 128 GiB |
| `intro-ml-transformers` | 10 | `week10/brev/docker-compose.yml` | GPU · AWS g6.xlarge | 0.99 | 128 GiB |
| `intro-ml-genai` | 11 | `week11/brev/docker-compose.yml` | GPU · AWS g6.xlarge — the **fallback**; Week 11 is designed for students' own laptops | 0.99 | 150 GiB |

**Why these instance types:** on Nov 30 2026 the original GCP n2d-standard-4
and GCP L4 (g2-standard-4) were out of stock, and AWS m8i-flex.xlarge failed
to provision. Stock changes; if a deploy page shows "out of stock", edit the
Launchable's hardware (Brev's deploy-time **Change** compute picker shows no
options, so the edit has to be made on the Launchable itself).

Each Launchable opens on its first week's Day 1 notebook. For later weeks in the
same part, students open `intro-ml-programming/weekN/student_materials/` in the
JupyterLab file browser — every week's files are already in the image.

### Creating a Launchable (click-path)

brev.nvidia.com → Launchables → **Create Launchable**:

1. **Details:** name (`intro-ml-<image>`) and a description that names the
   weeks and topics.
2. **Default hardware configuration:** pick the instance and disk from the
   table above. CPU images are x86_64-only, so don't pick ARM64.
3. **Software configuration:** **Docker Compose** → leave "Install Jupyter on
   the host" **off** (the compose file runs its own JupyterLab) → "Provide
   GitHub/Gitlab URL" → paste the compose URL → **Submit** (it previews the
   `base` and `jupyter` services) → Next.
4. **Source:** none ("I don't have any code files").
5. **Network:** the `jupyter-1` secure link on port 8888 (created
   automatically). No other ports.
6. **View access:** **Only my organization**. The form defaults to "Anyone
   with the link"; change it.
7. **Create Launchable**, then copy the deploy link from the 🔗 icon on the
   Launchables page. That's the link students get.

### Current deploy links

| Launchable | Deploy link |
|---|---|
| intro-ml-part1 | https://brev.nvidia.com/launchable/deploy?launchableID=env-3Mpyk87TghHJh8dzAHejQa1Mv9T |
| intro-ml-part2 | https://brev.nvidia.com/launchable/deploy?launchableID=env-3Mpzsmi73SW0FAGSR7nseqjafR7 |
| intro-ml-vision | https://brev.nvidia.com/launchable/deploy?launchableID=env-3Mq00uMb555LQ6e5TZjDbJrZ8ZQ |
| intro-ml-transformers | https://brev.nvidia.com/launchable/deploy?launchableID=env-3Mq09KuClg4mld5O3Mc9WDPjoms |
| intro-ml-genai | https://brev.nvidia.com/launchable/deploy?launchableID=env-3Mq0HZOD5IWtdxH7coDkCny0lGO |

The older per-week Launchables (`intro-ml-week8`, `intro-ml-week-1-1`) predate
this layout and can be deleted.

## How it behaves day to day

- **First boot of an instance** takes about 10–15 minutes: Brev provisions
  the machine, pulls the image, and populates the `intro-ml-programming` volume
  from it. Tell students to **start their instance at least 30 minutes before
  class**. JupyterLab opens on the part's first Day 1 notebook. Opening the
  `jupyter-1` link asks the student to sign in with their NVIDIA account; that
  is expected.
- **Stop vs. delete:** stopping an instance keeps the volume, so student edits
  survive (a stopped instance still bills a little for storage). Deleting it
  discards edits and stops all charges. Students can keep one instance for a
  whole part; they should delete it when the part is over, and export anything
  they want to keep first.
- **Content updates while an instance is kept for weeks:** the boot-time pull
  only fast-forwards. If a student has edited a notebook that you later fix,
  the pull can't merge it and they keep their copy. Ask students to work in a
  copy of each notebook (File → Save As) if they'll keep an instance.
- **Notebook fixes** land without a rebuild: the base service runs
  `git pull --ff-only` at every boot. Rebuild images only when dependencies,
  prefetch scripts, or entrypoints change (the workflow triggers itself on
  `brev/**` changes).
- **Week 11 is laptop-first.** Since the August 2026 restructure, Week 11 runs
  on students' own laptops (its pre-class setup notebook downloads the models).
  Its Launchable is the GPU fallback for students whose laptops can't keep up;
  every model the week needs (SmolLM2-1.7B, Stable Diffusion 1.5,
  and the sentiment/NER/zero-shot pipelines) is already baked into the image,
  so students on Brev skip the setup notebook.
- **The Rebuild with an LLM homework** (every week's
  `student_materials/rebuild_with_llm/`) runs in the same image; its data ships
  in the repo, so nothing extra is baked in. Students direct their own AI
  assistant, which runs outside Brev, so tell them to download that week's
  `assistant_folder/` into an empty folder on their laptop for the assistant,
  and to run the code in the notebook on Brev. Single files download with
  JupyterLab's right-click → Download; weeks 9 and 11 have subfolders, so zip
  first in a JupyterLab terminal (`cd` to the week's `rebuild_with_llm/`, then
  `python -m zipfile -c assistant_folder.zip assistant_folder/` — the images
  don't include the `zip` program) and download the zip.
- **Testing:** run every notebook end-to-end inside a deployed instance with
  `scripts/nbtest/launch_tests.sh` (see [MAINTAINING.md](MAINTAINING.md)). The
  entrypoint's `IML_RUN_TESTS=1` hook (runs `weekN/brev/test.bash`) exists but
  no week has a `test.bash`.
- **Week 11 image size:** the optional Phi-3 model is deliberately not baked in.
  With it, Brev timed out pulling the image and showed "Build failed" while
  the download carried on. If a Week 11 instance ever shows "Build failed",
  wait 15–20 minutes and try the `jupyter-1` link before deleting it.
- **Dependency pins.** An image rebuild installs the newest versions its
  requirements allow. `brev/images/requirements-common.txt` caps numpy,
  pandas, scipy and scikit-learn at the last verified versions, because
  uncapped versions broke the week 1 Boston fetch in the Nov 2026 rebuild.
  Raise a cap only after re-running the affected notebooks. A failed build
  never replaces the published image — ghcr keeps serving the last good
  `latest` — so a red build doesn't break running classes, but it does block
  every later change to that image until fixed.

## Local development

```bash
# Build one image locally (from the repo root)
docker build -f brev/images/dockerfile --target part1 -t ghcr.io/lwgray/intro-ml-part1:latest .

# Run a week's stack locally
docker compose -f week1/brev/docker-compose.yml up
# JupyterLab: http://localhost:8888
```
