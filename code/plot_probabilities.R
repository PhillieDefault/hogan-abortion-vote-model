# Line chart of the predicted chance of voting for Hogan. Men and women get their own panel.
library(ggplot2)

plot_probabilities <- function(people) {
  people$sex <- ifelse(people$female == 1, "Women", "Men")
  people$party <- factor(people$party, levels = c("Strong Republican", "Independent", "Strong Democrat"))
  ends <- people[people$abortion_restrict %in% c(1, 4), ]
  names_at_end <- people[people$abortion_restrict == 4, ]

  ggplot(people, aes(abortion_restrict, probability, color = party)) +
    geom_line(linewidth = 0.9) +
    geom_point(size = 2.6) +
    geom_text(data = ends, aes(label = paste0(round(probability * 100), "%")),
              color = "#191919", size = 3.1, vjust = -1.1, show.legend = FALSE) +
    geom_text(data = names_at_end, aes(label = party), color = "#191919", size = 3.1,
              hjust = 0, nudge_x = 0.22, show.legend = FALSE) +
    facet_wrap(~sex) +
    scale_color_manual(values = c("Strong Republican" = "#ec4647", "Independent" = "#8a8a8a",
                                  "Strong Democrat" = "#257de0"), guide = "none") +
    scale_x_continuous(breaks = 1:4, limits = c(0.9, 5.6),
                       labels = c("Generally\navailable", "Some\nlimits", "Rare\ncases", "Never\nlegal")) +
    scale_y_continuous(labels = function(p) paste0(p * 100, "%"), limits = c(0, 1)) +
    labs(title = "Independents move the most",
         subtitle = "Predicted chance of voting for Hogan, by view on abortion and party",
         x = NULL, y = NULL) +
    theme_minimal(base_size = 11) +
    theme(panel.grid.minor = element_blank(), panel.grid.major.x = element_blank(),
          panel.grid.major.y = element_line(color = "#e7e7e7", linewidth = 0.3),
          plot.title = element_text(face = "bold"), plot.title.position = "plot",
          plot.subtitle = element_text(color = "#666666"),
          axis.text = element_text(color = "#666666"), strip.text = element_text(face = "bold", hjust = 0))
}
