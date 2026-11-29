# Data Dictionary — Quillfield's help desk files

*As provided by Quillfield's AI help desk.*

## `docs/` — the policy pages

Eight plain-text files, one policy per file. Each file starts with a short
title sentence (for example, "GPU requests.") followed by two or three
sentences of policy. The file name is the page's ID.

| File | Topic |
|---|---|
| `01_approved_models.txt` | Which language models staff may use |
| `02_image_generation.txt` | The approved image model and where generated images may be used |
| `03_gpu_requests.txt` | How to reserve a GPU, and the limits |
| `04_customer_data.txt` | Customer data and chatbots |
| `05_prompt_logs.txt` | How long prompts are kept, and who can read them |
| `06_help_desk_hours.txt` | When the AI help desk is staffed |
| `07_training.txt` | Required AI training for new employees |
| `08_api_keys.txt` | API keys and subscriptions for outside AI services |

## `questions.csv` — the test questions

| Column | Meaning |
|---|---|
| `id` | Question ID, `q1` to `q8` |
| `question` | The question as a staff member asked it, lightly edited from a real help desk ticket |
