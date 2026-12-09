# Where do Americanists get their PhDs? Replication files

Mohamed Aljahmi. Code and data for https://maljahmi.github.io/phd-origins.html

## Data

- `data/departments.csv`: the 122 US departments that grant a political science PhD (the set used by Jepson and Hatemi 2025), their US News 2025 rank (blank outside the top 50), and the number of American politics professors in each.
- `data/faculty.csv`: 973 tenured and tenure-track American politics professors at those departments, collected October to December 2026. One row per professor: department, name, title, how the roster was built, PhD school, field and year, whether the PhD is from the same school, a confidence rating, and the public source (CV or department page) for every entry.
- Jepson and Hatemi (2025) data, used only as a cross-check: download `PhDMatters011025.csv` in its original CSV format from the authors' Dataverse replication files and put it in `data/`. It is not redistributed here. Without it, the script skips that comparison.

The professors' information comes from their own public CVs and department pages. To correct an entry, email maljahmi00@gmail.com.

## How the data were collected

AI agents read department pages, CVs and bios and recorded the PhD school, year and source link. Every entry was then checked against its source; see the "How I built this" section of the page for the checks and their results. There is no collection script to rerun: the CSV files are the data.

## Running it

Requires R (any version 4.x); base R only, no packages.

```
Rscript replicate.R
```

Runtime: under a second. It prints every number on the page: counts, confidence ratings, the top-20 and five-program shares for all, top 50 and top 20 departments, the 15 largest feeder programs, the cohort shares, and the Jepson and Hatemi comparison.

## Reference

Jepson, Ben, and Peter K. Hatemi. 2025. "Where You Earn Your PhD Matters." *PS: Political Science & Politics*. https://doi.org/10.1017/S1049096525000071
