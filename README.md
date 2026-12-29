# Unofficial Northern Hemisphere Surface Weather Charts Archive (Personal Study Project)

A personal, non-commercial hobby project for automatically collecting and archiving publicly available surface synoptic weather analysis charts (Northern Hemisphere & North America) for meteorological study and historical reference.

> **Note:** This is an independent, unofficial student/enthusiast repository. It is **not** affiliated with, endorsed by, or connected to any government meteorological agency.

---

## Archived Charts

Every scheduled daily run downloads 4 full-resolution surface analysis charts corresponding to the four primary synoptic observation times (`00`, `06`, `12`, and `18 UTC`):

| Output Filename Suffix | Source Chart ID | Synoptic Time (UTC) | Coverage & Description |
| :--- | :--- | :--- | :--- |
| `*_Canada_SFC_00UTC_jac00.gif` | `jac00_100.gif` | `00:00 UTC` | Surface Analysis — Northern Hemisphere & North America (isobars, fronts, pressure centers) |
| `*_Canada_SFC_06UTC_935.gif` | `935_100.gif` | `06:00 UTC` | Surface Analysis — Northern Hemisphere & North America (isobars, fronts, pressure centers) |
| `*_Canada_SFC_12UTC_941.gif` | `941_100.gif` | `12:00 UTC` | Surface Analysis — Northern Hemisphere & North America (isobars, fronts, pressure centers) |
| `*_Canada_SFC_18UTC_951.gif` | `951_100.gif` | `18:00 UTC` | Surface Analysis — Northern Hemisphere & North America (isobars, fronts, pressure centers) |

---

##  Repository Structure

```text
.
├── .github/
│   └── workflows/
│       └── download.yml        # GitHub Actions workflow configuration
├── canada_maps/
│   └── YYYY-MM-DD/             # Daily archive folders (UTC date)
│       ├── YYYYMMDD_HHMM_Canada_SFC_00UTC_jac00.gif
│       ├── YYYYMMDD_HHMM_Canada_SFC_06UTC_935.gif
│       ├── YYYYMMDD_HHMM_Canada_SFC_12UTC_941.gif
│       ├── YYYYMMDD_HHMM_Canada_SFC_18UTC_951.gif
│       └── download_log.txt    # Execution and download status log
├── download_canada.R           # Main R download script
├── LICENSE                     # Code license (MIT)
└── README.md                   # Project documentation
```

---

##  Automation & Setup

### Schedule (GitHub Actions)
The workflow runs automatically once per day via `cron` at **21:15 UTC** (after all four synoptic terms `00Z`, `06Z`, `12Z`, and `18Z` have been published on the server). Manual runs are also supported via `workflow_dispatch`.

### Local Execution
To run the script locally, ensure **R** (`>= 4.0`) and the `httr` package are installed:

```r
install.packages("httr")
source("download_canada.R")
```

---

##  Data Sources & Attribution

All meteorological charts are retrieved directly from public weather analysis directories provided by **Environment and Climate Change Canada (ECCC) / Meteorological Service of Canada (MSC)**:

* **Weather Analysis Charts Index:**  
  [https://weather.gc.ca](https://weather.gc.ca)
* **Surface Analysis Portal:**  
  [https://weather.gc.ca](https://weather.gc.ca)

---

##  Licenses, Copyright & Legal Disclaimer

### 1. Meteorological Data (Open Government Licence — Canada)
* **Data License:** Weather charts and meteorological products published by **Environment and Climate Change Canada (ECCC)** are governed by the [Open Government Licence — Canada](https://canada.ca), which permits copying, modifying, publishing, and distributing the information for non-commercial and commercial purposes with proper attribution.
* **Attribution:** *Contains information licensed under the Open Government Licence – Canada (Source: Environment and Climate Change Canada).*
* **No Ownership Claimed:** The repository maintainer does not claim ownership, authorship, or copyright over any archived meteorological images or data.
* **Takedown Policy:** This repository operates solely as a non-commercial, automated archival mirror of publicly accessible data. If any rights holder believes that any content infringes their rights or violates terms of service, please open an issue or contact the repository owner for immediate removal.

### 2. Operational & Safety Disclaimer (NO WARRANTY)
* **NOT FOR OPERATIONAL USE:** The archived charts are provided strictly for **educational, academic, research, and historical reference purposes only**.
* **DO NOT USE FOR NAVIGATION OR SAFETY:** Do **NOT** use the files in this repository for marine navigation, aviation, flight planning, emergency response, or any decisions involving the protection of life or property. Always obtain official, real-time meteorological products directly from [Environment and Climate Change Canada](https://weather.gc.ca).
* **Limitation of Liability:** All data and scripts are provided **"AS IS"**, without warranty of any kind, express or implied, including accuracy, completeness, or timeliness. In no event shall the repository author or contributors be liable for any direct, indirect, incidental, or consequential damages arising from the use or inability to use this repository.

### 3. Source Code License (MIT)
The automation scripts (`download_canada.R` and GitHub Actions workflows) are licensed under the **MIT License** — see the [LICENSE](LICENSE) file for full legal terms.
