---
type: 'readme'
project: ''
created: ''
---

# {Project Name}

One-paragraph abstract of the project (what was tested, N, key finding).

## Links
- **OSF**: {url} — materials, code, anonymized data
- **Preregistration**: {url or 'not preregistered; see Transparency below'}
- **Preprint / paper**: {doi}

## Repository contents
- `Scripts/` — numbered pipeline (00_import -> 04_figures); `run_all.R` rebuilds everything from `Data/analysis/`
- `Materials/` — survey instruments and stimuli as administered
- `Data/analysis/` — anonymized analysis data (present only if sharing authorized; otherwise see OSF Data component README)
- `Data/{study}_codebook.md` — variable-level documentation

## Reproducing the analyses
1. Open the project, run `renv::restore()` if `renv.lock` present
2. `source('Scripts/run_all.R')`
3. Session info for the published results: `Scripts/session_info/`

## Data availability
Raw and de-identified data contain participant identifiers and are stored offline per REB protocol {number}; anonymized data are available {on OSF / on reasonable request / after embargo}.

## Transparency notes
- Confirmatory vs. exploratory status of each analysis: {list or link}
- Known deviations from plan: 
