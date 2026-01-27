devtools::load_all(".")

# ---- helper: dedupe named palette vectors
dedupe_pal <- function(pal) pal[!duplicated(names(pal))]

# ---- 1) start from 3D palettes (if they have baked-in colours)
pal3d_cor <- ggsegExtra::make_palette_ggseg(aal3_cor3d)
pal3d_cer <- ggsegExtra::make_palette_ggseg(aal3_cer3d)
pal3d_bg  <- ggsegExtra::make_palette_ggseg(aal3_bg3d)

# combine 3D-derived palette lists
brain_pals <- c(pal3d_cor, pal3d_cer, pal3d_bg)

# ---- 2) add 2D palettes (override/add explicitly)
brain_pals$aal3_cor2d <- dedupe_pal(aal3_cor2d$palette)
brain_pals$aal3_cer2d <- dedupe_pal(aal3_cer2d$palette)
brain_pals$aal3_bg2d  <- dedupe_pal(aal3_bg2d$palette)

# ---- 3) save internal palettes
usethis::use_data(brain_pals, internal = TRUE, overwrite = TRUE)
