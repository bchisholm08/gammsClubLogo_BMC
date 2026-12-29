# BMCgammsClubLogo

R script that generates an R package hex-sticker style logo for the GAMMs (Generalized Additive Models and More) Club.

## Contents

```
BMCgammsClubLogo/
├── code/
│   ├── gammsClubLogo.R                    # generates the original logo
│   └── gamms_club_hex.svg                 # script output
├── logos/
│   ├── editedLogoImages.pptx              # PowerPoint edits and early variations
│   ├── num6_OGpptxFile.svg                # PowerPoint design, starting point for the final logos
│   ├── gammsClubLogo_base.svg             # final logo, navy and gold
│   ├── gammsClubLogo_altColorway.svg      # final logo, cream and blue
│   ├── gammsClubLogo_greyscale.svg        # final logo, greyscale
│   ├── gammsClubLogo_ESTyr.svg            # navy and gold, with "est. 20xx" line
│   ├── gammsClubLogo_ESTyr_altColorway.svg  # cream and blue, with "est. 20xx" line
│   └── pngVersions/                       # PNG exports of the final logos
│       ├── gammsClubLogo_base.png
│       ├── gammsClubLogo_altColorway.png
│       ├── gammsClubLogo_greyscale.png
│       └── gammsClubLogo_ESTyr.png
├── .gitignore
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

This writes `gamms_club_hex.svg` to the working directory. The script does not create anything in `logos/`; those files were made by editing the script output in PowerPoint, then finalizing the logos in Inkscape.

## Notes

Smooths are fit with the setting `fx = TRUE` (unpenalized), so that `k` alone dictates the 'wiggliness' of each curve. With the default REML penalization, the high-`k` curves would come out plottted nearly identical.