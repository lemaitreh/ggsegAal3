library(testthat)
library(ggseg)
library(ggseg3d)
library(ggplot2)

# ggseg ----
context("test-palettes")
test_that("check new palettes work", {
  
  expect_equal(length(brain_pal("aal3_cor2d", package = "ggsegAal3")), 45)
  expect_equal(length(brain_pal("aal3_bg2d",  package = "ggsegAal3")), 22)
  expect_equal(length(brain_pal("aal3_cer2d", package = "ggsegAal3")), 17)
  
  expect_error(brain_pal("aal3_cor2d"), "not a valid")
  
  expect_true(all(brain_regions(aal3_cor2d) %in% names(brain_pal("aal3_cor2d", package = "ggsegAal3"))))
  expect_true(all(brain_regions(aal3_bg2d)  %in% names(brain_pal("aal3_bg2d",  package = "ggsegAal3"))))
  expect_true(all(brain_regions(aal3_cer2d) %in% names(brain_pal("aal3_cer2d", package = "ggsegAal3"))))
})

context("test-ggseg-atlas")
test_that("atlases are true ggseg atlases", {
  
  expect_true(is_brain_atlas(aal3_cor2d))
  expect_true(is_brain_atlas(aal3_bg2d))
  expect_true(is_brain_atlas(aal3_cer2d))
  
})

context("test-ggseg")
test_that("Check that polygon atlases are working", {
  
  # cor2d
  expect_is(ggseg(atlas = aal3_cor2d), c("gg","ggplot"))
  expect_is(ggseg(atlas = aal3_cor2d, mapping = aes(fill = region)), c("gg","ggplot"))
  expect_is(
    ggseg(atlas = aal3_cor2d, mapping = aes(fill = region)) +
      scale_fill_brain("aal3_cor2d", package = "ggsegAal3"),
    c("gg","ggplot")
  )
  expect_is(
    ggseg(atlas = aal3_cor2d, mapping = aes(fill = region), adapt_scales = FALSE),
    c("gg","ggplot")
  )
  
  # bg2d
  expect_is(ggseg(atlas = aal3_bg2d), c("gg","ggplot"))
  expect_is(ggseg(atlas = aal3_bg2d, mapping = aes(fill = region)), c("gg","ggplot"))
  expect_is(
    ggseg(atlas = aal3_bg2d, mapping = aes(fill = region)) +
      scale_fill_brain("aal3_bg2d", package = "ggsegAal3"),
    c("gg","ggplot")
  )
  expect_is(
    ggseg(atlas = aal3_bg2d, mapping = aes(fill = region), adapt_scales = FALSE),
    c("gg","ggplot")
  )
  
  # cer2d
  expect_is(ggseg(atlas = aal3_cer2d), c("gg","ggplot"))
  expect_is(ggseg(atlas = aal3_cer2d, mapping = aes(fill = region)), c("gg","ggplot"))
  expect_is(
    ggseg(atlas = aal3_cer2d, mapping = aes(fill = region)) +
      scale_fill_brain("aal3_cer2d", package = "ggsegAal3"),
    c("gg","ggplot")
  )
  expect_is(
    ggseg(atlas = aal3_cer2d, mapping = aes(fill = region), adapt_scales = FALSE),
    c("gg","ggplot")
  )
  
})

# ggseg3d ----
context("test-ggseg3d")
test_that("Check that mesh atlases are working", {
  
  expect_is(ggseg3d(atlas = aal3_cor3d), c("plotly", "htmlwidget"))
  expect_is(ggseg3d(atlas = aal3_bg3d),  c("plotly", "htmlwidget"))
  expect_is(ggseg3d(atlas = aal3_cer3d), c("plotly", "htmlwidget"))
  
})

context("test-ggseg3d-atlas")
test_that("atlases are true ggseg3d atlases", {
  
  expect_true(is_ggseg3d_atlas(aal3_cor3d))
  expect_true(is_ggseg3d_atlas(aal3_bg3d))
  expect_true(is_ggseg3d_atlas(aal3_cer3d))
  
})
