## Figure of the home page: run by hand from the root of the repository
library(PLNmodels); library(ggplot2); library(patchwork)
RhpcBLASctl::blas_set_num_threads(1)
options(mc.cores = 8)
data(oaks)

fit <- function(f) getBestModel(PLNPCA(f, data = oaks, ranks = seq(2, 30, by = 4)))
raw       <- fit(Abundance ~ 1 + offset(log(Offset)))
corrected <- fit(Abundance ~ 0 + tree + offset(log(Offset)))

map <- function(model, title, subtitle) {
  pct <- round(100 * model$percent_var[1:2], 0)
  d <- data.frame(model$scores[, 1:2], tree = oaks$tree, distance = oaks$distTOground)
  names(d)[1:2] <- c("PC1", "PC2")
  ggplot(d, aes(PC1, PC2, colour = distance, shape = tree)) + geom_point(size = 2.2) +
    scale_colour_viridis_c("Distance to\nground (cm)", end = .95) + scale_shape("Tree") +
    labs(title = title, subtitle = subtitle, x = paste0("PC1 (", pct[1], "%)"), y = paste0("PC2 (", pct[2], "%)")) +
    theme_bw(base_size = 12) + theme(panel.grid.minor = element_blank())
}
p <- map(raw, "Without covariate", "The three trees drive the picture") +
  map(corrected, "Tree effect in the model", "What remains within trees") +
  plot_layout(guides = "collect")
ggsave("images/oaks-pca.png", p, width = 10, height = 4.4, dpi = 130)
