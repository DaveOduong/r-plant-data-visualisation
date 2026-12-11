# CO2 dataset: histogram and pie chart
library(ggplot2)
library(dplyr)

data(CO2)

dir.create("figures", showWarnings = FALSE)
dir.create("data", showWarnings = FALSE)

# 1. Look at the data
head(CO2)
str(CO2)
summary(CO2$uptake)
write.csv(CO2, "data/CO2.csv", row.names = FALSE)

# 2. Histogram of a continuous variable (uptake)
mean_uptake <- mean(CO2$uptake)

p_hist <- ggplot(CO2, aes(x = uptake)) +
  geom_histogram(bins = 12, boundary = 0, fill = "#2f855a",
                 color = "black", linewidth = 0.3) +
  geom_vline(xintercept = mean_uptake, color = "#c53030",
             linetype = "dashed", linewidth = 0.9) +
  annotate("text", x = mean_uptake, y = Inf,
           label = paste0("Mean = ", round(mean_uptake, 1)),
           hjust = -0.1, vjust = 1.8, color = "#c53030", size = 4) +
  labs(
    title = "Distribution of Plant CO2 Uptake Rates",
    x = "CO2 uptake (umol/m^2 sec)",
    y = "Count"
  ) +
  theme_minimal(base_size = 13)

print(p_hist)
ggsave("figures/co2_histogram.png", p_hist, width = 7, height = 5,
       dpi = 300, device = ragg::agg_png)

# 3. Pie chart of a categorical variable (Type)
type_shares <- CO2 %>%
  count(Type) %>%
  mutate(
    pct   = round(n / sum(n) * 100, 1),
    label = paste0(Type, "\n", pct, "%")
  )

print(type_shares)

p_pie <- ggplot(type_shares, aes(x = "", y = n, fill = Type)) +
  geom_col(width = 1, color = "white", linewidth = 1.2) +
  geom_text(aes(label = label), position = position_stack(vjust = 0.5),
            color = "white", size = 5, fontface = "bold") +
  coord_polar(theta = "y") +
  scale_fill_manual(values = c("#2f855a", "#2b6cb0")) +
  labs(title = "Proportion of Observations by Plant Origin") +
  theme_void(base_size = 14) +
  theme(
    legend.position = "none",
    plot.title = element_text(hjust = 0.5, face = "bold")
  )

print(p_pie)
ggsave("figures/co2_pie_type.png", p_pie, width = 6, height = 6,
       dpi = 300, device = ragg::agg_png)

