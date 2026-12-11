# PlantGrowth dataset: histogram and pie chart
library(ggplot2)
library(dplyr)

data(PlantGrowth)

dir.create("figures", showWarnings = FALSE)
dir.create("data", showWarnings = FALSE)

# 1. Look at the data
head(PlantGrowth)
str(PlantGrowth)
summary(PlantGrowth$weight)
write.csv(PlantGrowth, "data/PlantGrowth.csv", row.names = FALSE)

# 2. Histogram of a continuous variable (weight)
mean_weight <- mean(PlantGrowth$weight)

p_hist <- ggplot(PlantGrowth, aes(x = weight)) +
  geom_histogram(bins = 8, fill = "#2f855a",
                 color = "black", linewidth = 0.3) +
  geom_vline(xintercept = mean_weight, color = "#c53030",
             linetype = "dashed", linewidth = 0.9) +
  annotate("text", x = mean_weight, y = Inf,
           label = paste0("Mean = ", round(mean_weight, 2)),
           hjust = -0.1, vjust = 1.8, color = "#c53030", size = 4) +
  labs(
    title = "Distribution of Dried Plant Weights",
    x = "Dried weight",
    y = "Count"
  ) +
  theme_minimal(base_size = 13)

print(p_hist)
ggsave("figures/plantgrowth_histogram.png", p_hist, width = 7, height = 5,
       dpi = 300, device = ragg::agg_png)

# 3. Pie chart of a categorical variable (group)
group_shares <- PlantGrowth %>%
  count(group) %>%
  mutate(
    pct   = round(n / sum(n) * 100, 1),
    label = paste0(group, "\n", pct, "%")
  )

print(group_shares)

p_pie <- ggplot(group_shares, aes(x = "", y = n, fill = group)) +
  geom_col(width = 1, color = "white", linewidth = 1.2) +
  geom_text(aes(label = label), position = position_stack(vjust = 0.5),
            color = "white", size = 5, fontface = "bold") +
  coord_polar(theta = "y") +
  scale_fill_manual(values = c("#2f855a", "#2b6cb0", "#b7791f")) +
  labs(title = "Share of Plants by Treatment Group") +
  theme_void(base_size = 14) +
  theme(
    legend.position = "none",
    plot.title = element_text(hjust = 0.5, face = "bold")
  )

print(p_pie)
ggsave("figures/plantgrowth_pie_group.png", p_pie, width = 6, height = 6,
       dpi = 300, device = ragg::agg_png)

