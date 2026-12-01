# Maintaining the launchable repo

How to bring the Brev environment up from scratch, keep this repo in sync with
the course source, rebuild the images, and prove that every notebook still runs.

Two repositories are involved:

| | Course source | This launchable repo |
|---|---|---|
| Where | the private course repository (teaching guides, instructor materials, answer keys) | `github.com/lwgray/intro-ml-programming` — **public** |
| Holds | everything | only what students need: each week's `student_materials/`, `appendices/`, a student-facing `README.md`, and `brev/` |
| Edit here? | **yes — fix content here first** | only for Brev config, the student READMEs, and the docs |

**Rule of thumb:** fix course content in the course source, then sync it here.
Never fix a notebook only in this repo, or the next sync will undo the fix.

---

## 1. Bring-up from scratch

1. **Publish the images.** Push to `main`, or run the **Build Brev images**
   workflow from the Actions tab (input `all`). It builds all five targets and
   pushes `ghcr.io/lwgray/intro-ml-<image>:latest` (plus a commit-SHA tag).
   Expect about 45 minutes.
2. **Make the five packages public** (once): GitHub → Profile → Packages →
   each `intro-ml-*` package → Package settings → Change visibility → Public.
   Brev pulls anonymously, so a private package makes every deploy fail at the
   image pull.
3. **Create the five Launchables.** Follow the click-path and instance table in
   [brev_setup.md](brev_setup.md#the-five-launchables). Copy each deploy link.
4. **Test.** Deploy each Launchable once and run its notebooks (section 4).
   Delete the test instances afterwards.

## 2. Keep this repo in sync with the course source

### What moves, and what never does

- **Copied:** each week's `student_materials/` and `appendices/`, weeks 1–11.
- **Never copied:** `teaching_guide/`, `instructor_materials/`, solutions kept in
  instructor folders, the course source's week READMEs (this repo's are
  hand-edited student versions with no instructor links), internal planning
  docs, and everything in [`scripts/sync_excludes.txt`](../scripts/sync_excludes.txt):
  superseded `misc/`/`old/`/`archive/` folders, virtual environments, model
  artifacts and downloaded datasets, and browser-saved claude.ai pages.
- **Kept only here, on purpose:** the Week 6 Keras setup guides in
  `week6/student_materials/`, a few visuals folders (weeks 2–4), Week 9's
  `flowers/` dataset and fallback checkpoint, and the `.keras`/`.pkl` files
  already committed here. The sync doesn't touch them.

### The procedure

```bash
# 1. Preview what would change (nothing is copied)
scripts/sync_from_course.sh /path/to/course-source

# 2. Copy and scan
scripts/sync_from_course.sh /path/to/course-source --apply
```

`--apply` copies with checksums (so only real changes count), never deletes,
and then scans every changed or new file for private details (local
`/Users/...` paths, email addresses, claude.ai artifact links). **If the scan
reports anything, fix it before committing.** Old error tracebacks saved in a
notebook's outputs are the usual culprit; clear those outputs.

Then:

3. **Check "only in the launchable repo".** That list is files that exist
   here but not in the course source: either a deliberate extra (above) or a
   file renamed/removed upstream that needs a `git rm` here.
4. **Update the week READMEs by hand** if the week's materials changed (new
   folder, new homework). Keep them student-facing: no links to teaching guides
   or instructor materials.
5. **Commit and push.** A content-only push needs **no image rebuild**:
   instances `git pull` at every boot, so new deploys get it automatically.
   Already-running instances get it on their next start, unless the student
   edited the same notebook (the pull only fast-forwards).

## 3. Rebuilding the images

The workflow rebuilds all five images automatically on any push that touches
`brev/**`, and manually from the Actions tab (pick one target or `all`).

**Rebuild when** dependencies, prefetch scripts, entrypoints or the Dockerfile
change, or a week needs a new pre-cached dataset or model. **Don't rebuild**
for notebook or README changes.

**Watch the run:** `gh run list -R lwgray/intro-ml-programming -L 3`. A failed
build **never replaces** the published image (ghcr keeps the last good
`latest`), so classes keep working, but every later change to that image is
blocked until the build is fixed.

**Failures seen so far, and their permanent fixes:**

| Symptom in the build log | Cause | Fix in place |
|---|---|---|
| `TypeError: expected string or bytes-like object, got 'int'` in `fetch_openml('boston')` | New pandas/scikit-learn releases broke sklearn's ARFF parser | `requirements-common.txt` caps numpy/pandas/scipy/scikit-learn at verified versions. Raise a cap only after re-running the affected notebooks |
| `CERTIFICATE_VERIFY_FAILED ... api.openml.org` | Outage at the data host | The part1 stage seeds `/opt/caches` and `/opt/data` from the last published part1 image; `fetch_openml` reads its cache first. A brand-new dataset still needs the host up once |
| `No module named 'distutils'` (at run time) | Python 3.12 removed it; yellowbrick 1.5 imports it | `setuptools` in `requirements-common.txt` |

**Image size matters on Brev.** Brev's setup step times out if the image pull
takes too long, and then shows "Build failed" even though the pull continues.
That happened with Week 11 until the optional Phi-3 model was removed. Before
adding a large model to any image, ask whether students really need it
pre-cached.

## 4. Testing every notebook on Brev

[`scripts/nbtest/`](../scripts/nbtest/) runs the course notebooks end-to-end
inside a deployed instance, using the instance's own image. It needs the Brev
CLI installed and logged in
([install guide](https://docs.nvidia.com/brev/cli/getting-started)).

```bash
# 1. Deploy the Launchable from its deploy link and wait until it's ready
brev ls                       # STATUS RUNNING, SHELL READY

# 2. Start the run (returns immediately)
scripts/nbtest/launch_tests.sh <instance-name> part1     # or part2 vision transformers genai

# 3. Check progress / results
scripts/nbtest/launch_tests.sh <instance-name> --status

# 4. Delete the instance when done
brev delete <instance-name>
```

- **Which notebooks:** [`scripts/nbtest/notebooks.txt`](../scripts/nbtest/notebooks.txt)
  lists 59: each week's live-session, pair-programming, guided-practice
  solutions, post-class solutions and pre-class notebooks. Edit it when
  notebooks are added or renamed.
- **Reading results:** `[passed]` means no cell raised an error. `[errors]`
  shows how many errors came from `____` student blanks (`blank=`). Notebooks
  with blanks and no solutions copy are expected to stop at the first blank;
  any error that isn't a blank (or a follow-on from one) is a real bug.
- **Week 9 post-class** (`week9_postclass_exercise.ipynb` and its solutions)
  uses the student's own photos in `my_data/`; without that folder it falls
  back to the in-class flowers, so it runs in tests too.
- **Runtime (measured Nov 30 2026):** part1 ≈ 5 min, part2 ≈ 20 min (Keras
  training on CPU), vision ≈ 16 min, transformers ≈ 4 min, genai ≈ 5 min. Week 8's `week8_live_session.ipynb`, the one
  students are asked to test, runs in about 2 minutes on the L4.
- **Executed copies** stay in the container at `/tmp/nbtest/`; the student
  copies are never overwritten.
- **If `brev exec` prints nothing or "Connection failed",** run `brev refresh`
  and retry; new instances sometimes need a minute before SSH works.

The full record of the first end-to-end test (Nov 30 2026) — every problem
found and how it was fixed — is kept with the course source.
