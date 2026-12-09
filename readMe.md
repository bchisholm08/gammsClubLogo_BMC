# BMCgammsClubLogo

R script that generates a R package hex-sticker style logo for the GAMMs (Generalized Additive Models and More) Club.

## Contents

```
BMCgammsClubLogo/
├── code/
│   ├── gammsClubLogo.R             # generates the logo
│   ├── gamms_club_hex.svg          # script output
│   └── gammsClubLogo_touchUp.pptx  # final cosmetic edits done outside R
└── readMe.md
```

## Requirements

- R/RStudio
- R packages: `ggplot2`, `mgcv`
- Optional: `svglite` (falls back to base `grDevices::svg()`, which needs Cairo)

## Usage

From the `code/` directory:

```r
source("gammsClubLogo.R")
```

This writes `gamms_club_hex.svg` to the working directory. This will not create the ```.pptx``` file, you must import the resulting .svg file. 

## Notes

Smooths are fit with the setting `fx = TRUE` (unpenalized), so that `k` alone dictates the 'wiggliness' of each curve. With the default REML penalization, the high-`k` curves would come out nearly identical.