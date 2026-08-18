result <- sum(1:10)
print(result)

library(tidyverse)

diamonds_plot <- ggplot(diamonds, aes(x = carat, y = price, color = cut)) +
	geom_point(alpha = 0.35, size = 1.2) +
	scale_color_viridis_d(option = "D", end = 0.9) +
	labs(
		title = "The Price of a Diamond",
		subtitle = "Larger stones tend to command higher prices, with cut adding another layer of variation",
		x = "Carat",
		y = "Price (USD)",
		color = "Cut"
	) +
	theme_minimal(base_size = 12) +
	theme(
		plot.title = element_text(face = "bold", size = 18),
		plot.subtitle = element_text(color = "grey35"),
		legend.position = "bottom",
		panel.grid.minor = element_blank()
	)

ggsave("diamonds-1.png", diamonds_plot, width = 10, height = 7, dpi = 300)