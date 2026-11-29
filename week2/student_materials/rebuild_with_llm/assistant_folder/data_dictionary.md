# Data Dictionary — `alder_ridge_fna.csv`

*As provided by Alder Ridge's data team.* One row per tumor (one patient's
fine-needle aspirate). 30 measurement columns plus the diagnosis.

The image software measures ten properties of every cell nucleus in the image,
then records each property three ways:

| Column prefix / suffix | Meaning |
|---|---|
| `mean_<property>` | Average over all nuclei in the image |
| `<property>_error` | Standard error of that average (how much it varies between nuclei) |
| `worst_<property>` | Average of the three **largest** values in the image ("worst" means largest, not most dangerous) |

| Property | Meaning |
|---|---|
| `radius` | Average distance from the center to the edge of the nucleus |
| `texture` | Variation in gray-scale brightness inside the nucleus |
| `perimeter` | Length of the nucleus outline |
| `area` | Area of the nucleus |
| `smoothness` | Local variation in radius lengths |
| `compactness` | perimeter² ÷ area − 1.0 |
| `concavity` | Severity of the concave (inward-curving) parts of the outline |
| `concave_points` | Number of concave parts of the outline |
| `symmetry` | Symmetry of the nucleus |
| `fractal_dimension` | "Coastline" roughness of the outline |

| Column | Meaning |
|---|---|
| `diagnosis` | **Target.** Final diagnosis, confirmed by biopsy or follow-up. **0 = malignant, 1 = benign** (the encoding used by the source dataset) |

All measurements are computed by the image software from the FNA image, before
the pathologist reads the case.
