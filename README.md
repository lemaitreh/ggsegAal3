
<!-- README.md is generated from README.Rmd. Please edit that file -->

# ggsegAal3 <img src='man/figures/logo.png' align="right" height="138.5" />

<!-- badges: start -->

[![DOI](https://zenodo.org/badge/1143180168.svg)](https://zenodo.org/badge/latestdoi/1143180168)
<!-- badges: end -->

This package contains dataset for plotting the
[aal3](https://www.gin.cnrs.fr/fr/outils/aal/) atlas ggseg and ggseg3d:

Automated anatomical labelling atlas 3. Rolls, E. T., Huang, C. C., Lin,
C. P., Feng, J., & Joliot, M., Neuroimage, 2020, 206, 116189,
<doi:10.1016/j.neuroimage.2019.116189>

Implementation of a new parcellation of the orbitofrontal cortex in the
automated anatomical labeling atlas. Rolls ET, Joliot M &
Tzourio-Mazoyer N. NeuroImage 2015, 122: 1-5.
<http://dx.doi.org/10.1016/j.neuroimage.2015.07.075>

Automated Anatomical Labeling of Activations in SPM Using a Macroscopic
Anatomical Parcellation of the MNI MRI Single-Subject Brain. N.
Tzourio-Mazoyer, B. Landeau, D. Papathanassiou, F. Crivello, O. Étard,
N. Delcroix, B. Mazoyer, and M. Joliot. NeuroImage 2002, 15 :273-289
<http://dx.doi.org/10.1006/nimg.2001.0978>

To learn how to use these atlases, please look at the documentation for
[ggseg](https://ggseg.github.io/ggseg/) and
[ggseg3d](https://ggseg.github.io/ggseg3d)

## Installation

We recommend installing the ggseg-atlases through the ggseg
[r-universe](https://ggseg.r-universe.dev/ui#builds):

``` r
# Enable this universe
options(repos = c(
    ggseg = 'https://ggseg.r-universe.dev',
    CRAN = 'https://cloud.r-project.org'))

# Install some packages
install.packages('ggsegAal3')
```

You can install the released version of ggsegAal3 from
[GitHub](https://github.com/) with:

``` r
# install.packages("remotes")
remotes::install_github("ggseg/ggsegAal3")
```

``` r
library(ggplot2)
library(ggseg)
library(ggseg3d)
library(ggsegAal3)

# cortex
plot(aal3_cor2d) +
  theme(legend.position = "bottom", 
        legend.text = element_text(size = 9)) +
  guides(fill = guide_legend(ncol = 6))
```

<img src="man/figures/README-unnamed-chunk-3-1.png" alt="" width="100%" />

``` r

# basal ganglia
plot(aal3_bg2d) +
  theme(legend.position = "bottom", 
        legend.text = element_text(size = 9)) +
  guides(fill = guide_legend(ncol = 6))
```

<img src="man/figures/README-unnamed-chunk-3-2.png" alt="" width="100%" />

``` r

# cerebellum
plot(aal3_cer2d) +
  theme(legend.position = "bottom", 
        legend.text = element_text(size = 9)) +
  guides(fill = guide_legend(ncol = 6))
```

<img src="man/figures/README-unnamed-chunk-3-3.png" alt="" width="100%" />

``` r
# cortex
library(dplyr)
ggseg3d(atlas = aal3_cor3d) %>% 
  add_glassbrain() %>% 
  pan_camera("right lateral")
```

<img src="man/figures/README-cor-3d-plot.png" alt="" width="100%" />

``` r
# basal ganglia
library(dplyr)
ggseg3d(atlas = aal3_bg3d) %>% 
  pan_camera("right lateral")
```

<img src="man/figures/README-bg-3d-plot.png" alt="" width="100%" />

``` r
# cerebellum
library(dplyr)
ggseg3d(atlas = aal3_cer3d) %>% 
  pan_camera("right lateral")
```

<img src="man/figures/README-cer-3d-plot.png" alt="" width="100%" />

Please note that the ‘ggsegAal3’ project is released with a [Contributor
Code of Conduct](CODE_OF_CONDUCT.md). By contributing to this project,
you agree to abide by its terms.
