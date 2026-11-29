# Week 7: Student Materials Guide

**Topic:** Deep Learning Best Practices - Production-Ready Neural Networks
**Framework:** Keras 3.x

---

## When to Use Each File

### Before Class (30 min)
| File | Location | Purpose |
|------|----------|---------|
| Pre-Class Study Guide | `pre_class/Week7_Pre_Class_Study_Guide.md` | Review Week 6, preview Week 7 topics |
| Pre-Class Practice | `pre_class/week7_preclass_practice.ipynb` | MNIST refresher (optional, 15-20 min) |

### Day 1: Live Session (3h 10min)
| File | Location | Purpose |
|------|----------|---------|
| Live Session Notebook | `day1_live_session/week7_live_session.ipynb` | Code along with instructor (Segments 2-6) |
| Pair Programming | `day1_pair_programming/week7_pair_programming.ipynb` | "Regularization Detective" exercise (Segment 7) |
| Student Workbook | `day1_live_session/Week7_Student_Workbook.md` | Notes template for during class |
| Glossary | `day1_live_session/Week7_Glossary.md` | Key terms reference |
| Keras Cheat Sheet | `day1_live_session/Week7_Keras_Cheat_Sheet.md` | Quick Keras syntax reference |

### Day 2: Deep Dive & Practice (1 hour)
| File | Location | Purpose |
|------|----------|---------|
| Guided Practice | `day2_guided_practice/week7_cifar10_guided.ipynb` | CIFAR-10 regularization (instructor-led) |
| Guided Solutions | `day2_guided_practice/week7_cifar10_guided_solutions.ipynb` | Reference after completing guided practice |

### After Class (45-60 min)
| File | Location | Purpose |
|------|----------|---------|
| Post-Class Exercise | `post_class/week7_postclass_exercise.ipynb` | Build Fashion-MNIST classifier from scratch (homework) |
| Post-Class Solutions | `post_class/week7_postclass_solutions.ipynb` | Check your work AFTER attempting exercise |
| Bonus Experiments | `post_class/week7_bonus_architecture_experiments.ipynb` | Optional architecture challenges |
| Self-Assessment | `post_class/Week7_Self_Assessment.md` | Check your understanding |
| Training Curves Guide | `post_class/Week7_Training_Curves_Interpretation_Guide.md` | Reference for interpreting curves |

---

## Key Concepts This Week

1. **Three-way split:** train (60%) / validation (20%) / test (20%)
2. **Overfitting detection:** Training curves show the gap
3. **Dropout:** Randomly deactivates neurons during training (rate=0.3)
4. **EarlyStopping:** Stops training when val_loss stops improving
5. **ModelCheckpoint:** Saves the best model automatically
6. **Model persistence:** `model.save()` and `load_model()`

---

## Datasets Used

| Dataset | Where Used | Description |
|---------|-----------|-------------|
| **Fashion-MNIST** | Day 1 + Post-class | 28x28 grayscale clothing images, 10 classes |
| **CIFAR-10 (subset)** | Day 2 | 32x32 color images (airplane, car, bird) |

---

*Week 7 Student Materials Guide | Version 1.0 | March 2026*
