# R dependencies for Quarto (knitr engine & Python interop via reticulate)
# Tambahkan package R lain yang dibutuhkan ke dalam vector `packages` di bawah ini

packages <- c(
  "knitr",
  "rmarkdown",
  "reticulate",
  "ggplot2"
)

installed <- rownames(installed.packages())
to_install <- setdiff(packages, installed)

if (length(to_install) > 0) {
  install.packages(to_install)
}
