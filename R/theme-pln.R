## Common look of the figures of the case studies (colours checked for colour blindness)
ink <- "#191919"; ink2 <- "#666666"; grid_col <- "#e7e7e7"
ramp_blue <- c("#cce3fd", "#84b9f3", "#257de0", "#0e3d7e")  # magnitude, light to dark
col_pos <- "#dc3c3d"; col_neg <- "#2370cd"                  # sign of an association

theme_pln <- function(base_size = 12, grid = "xy") {
  line <- element_line(colour = grid_col, linewidth = 0.3)
  theme_minimal(base_size = base_size) +
    theme(
      text = element_text(colour = ink), axis.text = element_text(colour = ink2),
      axis.title = element_text(colour = ink2, size = rel(0.9)),
      panel.grid.minor = element_blank(),
      panel.grid.major.x = if (grepl("x", grid)) line else element_blank(),
      panel.grid.major.y = if (grepl("y", grid)) line else element_blank(),
      strip.text = element_text(face = "bold", size = rel(1), hjust = 0, colour = ink),
      plot.title = element_text(face = "bold", size = rel(1.05)),
      plot.subtitle = element_text(colour = ink2, size = rel(0.9)),
      plot.title.position = "plot", legend.position = "bottom",
      legend.title = element_text(colour = ink2, size = rel(0.85)),
      legend.text = element_text(colour = ink2), panel.spacing = unit(1.4, "lines")
    )
}
