library(tidyverse)

diamonds_plot <- ggplot(diamonds, aes(x = price, fill = cut)) +
	geom_density(alpha = 0.65, color = "white", linewidth = 0.3) +
	facet_wrap(vars(clarity), ncol = 2) +
	scale_x_log10(labels = scales::dollar_format()) +
	scale_fill_viridis_d(option = "C", end = 0.9) +
	labs(
		title = "Diamond Prices by Clarity",
		subtitle = "Price distributions are shown on a logarithmic scale and colored by cut",
		x = "Price (USD, log scale)",
		y = "Density",
		fill = "Cut"
	) +
	theme_minimal(base_size = 12) +
	theme(
		plot.title = element_text(face = "bold", size = 18),
		plot.subtitle = element_text(color = "grey35"),
		legend.position = "bottom",
		panel.grid.minor = element_blank(),
		strip.text = element_text(face = "bold")
	)

ggsave("diamonds-2.png", diamonds_plot, width = 10, height = 8, dpi = 300)