Go to [brev.nvidia.com](https://brev.nvidia.com/), log in, and switch to the **John-Deere2-Brev** org (the `org-3GEO…` id is the same org). Launchables → Create Launchable.

There are **five Launchables, one per image**. Full details (instance types, why they were chosen, deploy links) are in [brev_setup.md](brev_setup.md#the-five-launchables).

| Name | Weeks | Compose file (`https://github.com/lwgray/intro-ml-programming/blob/main/…`) | Instance | Disk |
|---|---|---|---|---|
| intro-ml-part1 | 1–5 | `week1/brev/docker-compose.yml` | CPU · GCP n2-standard-4 | 64 GiB |
| intro-ml-part2 | 6–7 | `week6/brev/docker-compose.yml` | CPU · GCP n2-standard-4 | 64 GiB |
| intro-ml-vision | 8–9 | `week8/brev/docker-compose.yml` | GPU · AWS g6.xlarge (L4) | 128 GiB |
| intro-ml-transformers | 10 | `week10/brev/docker-compose.yml` | GPU · AWS g6.xlarge (L4) | 128 GiB |
| intro-ml-genai | 11 | `week11/brev/docker-compose.yml` | GPU · AWS g6.xlarge (L4), fallback for a laptop-first week | 150 GiB |

1. **Details:** the name above, and a description naming the weeks and topics.
2. **Default hardware configuration:** the instance and disk above (x86_64 only).
3. **Software configuration:** Docker Compose → "Install Jupyter on the host" **off** → "Provide GitHub/Gitlab URL" → paste the compose URL → **Submit** → Next.
4. **Source:** none.
5. **Network:** the auto-created `jupyter-1` secure link on port 8888; no other ports.
6. **View access:** **Only my organization** (the default is "Anyone with the link").
7. **Create Launchable**, then copy the deploy link from the 🔗 icon. **Save the deploy-page URL** — that's what students get.
